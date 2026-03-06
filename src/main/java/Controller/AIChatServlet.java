package Controller;
import DAO.UserDao;
import DAO.BookingDAO;
import DAO.MovieDAO;
import DAO.ShowtimeDAO;
import DAO.seatDAO;
import model.User;
import model.Booking;
import model.BookingDetail;
import model.Movie;
import model.Showtime;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.text.SimpleDateFormat;
import java.util.List;
import org.json.JSONObject;
import org.json.JSONArray;

@WebServlet(name = "AIChatServlet", urlPatterns = {"/aichat"})
public class AIChatServlet extends HttpServlet {
    private static final String GROQ_API_KEY = "YOUR_API_KEY";
    private static final String GROQ_API_URL = "YOUR_API_KEY";
    private static final String MODEL = "llama-3.3-70b-versatile";
    private static final int MAX_TOKENS = 1500;
    private static final double TEMPERATURE = 0.7;
    
    private UserDao userDao;
    private BookingDAO bookingDao;
    private MovieDAO movieDao;
    private ShowtimeDAO showtimeDao;
    private seatDAO seatDao;
    private SimpleDateFormat dateFormat;
    
    @Override
    public void init() throws ServletException {
        super.init();
        try {
            userDao = new UserDao();
            bookingDao = new BookingDAO();
            movieDao = new MovieDAO();
            showtimeDao = new ShowtimeDAO();
            seatDao = new seatDAO();
            dateFormat = new SimpleDateFormat("dd/MM/yyyy HH:mm");
            log("✅ AI Chat initialized successfully");
        } catch (Exception e) {
            log("❌ Error initializing AI Chat: " + e.getMessage());
            throw new ServletException("Failed to initialize AI Chat", e);
        }
    }
    
    // Hệ thống prompt đa ngôn ngữ
    private static final String SYSTEM_PROMPT
            = "You are Cinema AI Assistant - an intelligent assistant for movie theaters.\n\n"
            + "IMPORTANT LANGUAGE RULE:\n"
            + "- If the user asks in ENGLISH → Reply in ENGLISH\n"
            + "- If the user asks in VIETNAMESE → Reply in VIETNAMESE\n"
            + "- Always detect and match the user's language\n\n"
            + "TASKS:\n"
            + "✅ Answer about movies, showtimes, seats, bookings\n"
            + "✅ Use REAL DATA FROM DATABASE to answer\n"
            + "✅ Explain booking process\n"
            + "✅ Guide payment methods\n\n"
            + "RULES:\n"
            + "- Keep answers SHORT (3-5 sentences)\n"
            + "- Use emojis to be friendly\n"
            + "- Base 100% on provided data\n"
            + "- If information is missing, say clearly and guide\n"
            + "- MATCH THE USER'S LANGUAGE (English or Vietnamese)\n"
            + "- Don't make up information not in database";
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        try (PrintWriter out = response.getWriter()) {
            String message = request.getParameter("message");
            if (message == null || message.trim().isEmpty()) {
                // Phát hiện ngôn ngữ cho error message
                sendError(out, "Please enter a message! 💬");
                return;
            }
            
            HttpSession session = request.getSession(false);
            User user = (session != null) ? (User) session.getAttribute("user") : null;
            
            // Phát hiện ngôn ngữ
            String detectedLanguage = detectLanguage(message);
            
            log(String.format("📨 [%s] %s: %s",
                    detectedLanguage,
                    user != null ? user.getUsername() : "Guest",
                    message.substring(0, Math.min(50, message.length()))));
            
            // Lấy dữ liệu database với ngôn ngữ phù hợp
            String databaseContext = collectRealDatabaseData(message, user, detectedLanguage);
            
            // Gọi AI với context ngôn ngữ
            String aiResponse = callGroqAI(message, user, databaseContext, detectedLanguage);
            
            JSONObject json = new JSONObject();
            json.put("response", aiResponse);
            json.put("timestamp", System.currentTimeMillis());
            json.put("status", "success");
            json.put("language", detectedLanguage);
            
            out.print(json.toString());
        } catch (Exception e) {
            log("❌ Error: " + e.getMessage());
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            try (PrintWriter out = response.getWriter()) {
                sendError(out, "An error occurred! 😅");
            }
        }
    }
    
    /**
     * 🌐 PHÁT HIỆN NGÔN NGỮ
     */
    private String detectLanguage(String text) {
        // Đếm ký tự tiếng Việt có dấu
        int vietnameseChars = 0;
        String vietnamesePattern = "[àáảãạăằắẳẵặâầấẩẫậèéẻẽẹêềếểễệìíỉĩịòóỏõọôồốổỗộơờớởỡợùúủũụưừứửữựỳýỷỹỵđ]";
        
        for (char c : text.toLowerCase().toCharArray()) {
            if (String.valueOf(c).matches(vietnamesePattern)) {
                vietnameseChars++;
            }
        }
        
        // Nếu có >= 3 ký tự tiếng Việt có dấu → Vietnamese
        if (vietnameseChars >= 3) {
            return "vi";
        }
        
        // Check Vietnamese keywords
        String[] vietnameseKeywords = {"phim", "suất", "ghế", "vé", "đặt", "chiếu", 
            "xem", "rạp", "giá", "tiền", "thanh toán", "tài khoản", "lịch sử"};
        
        String lowerText = text.toLowerCase();
        for (String keyword : vietnameseKeywords) {
            if (lowerText.contains(keyword)) {
                return "vi";
            }
        }
        
        // Default: English
        return "en";
    }
    
    /**
     * 🔥 LẤY DỮ LIỆU THỰC TỪ DATABASE (Đa ngôn ngữ)
     */
    private String collectRealDatabaseData(String message, User user, String lang) {
        StringBuilder data = new StringBuilder();
        String msg = message.toLowerCase();
        boolean isVietnamese = "vi".equals(lang);
        
        try {
            // ===== 1. THÔNG TIN USER =====
            if (user != null) {
                data.append(isVietnamese ? "\n=== THÔNG TIN TÀI KHOẢN ===\n" : "\n=== ACCOUNT INFORMATION ===\n");
                data.append(String.format("%s %s\n", isVietnamese ? "👤 Tên:" : "👤 Name:", user.getFullName()));
                data.append(String.format("📧 Email: %s\n", user.getEmail()));
                data.append(String.format("%s %s\n", isVietnamese ? "📞 SĐT:" : "📞 Phone:", user.getPhone()));
                data.append(String.format("%s %,.0f VNĐ\n", isVietnamese ? "💰 Số dư:" : "💰 Balance:", user.getBalance()));
                data.append(String.format("🎭 Role: %s\n", user.getRole()));
            } else {
                data.append(isVietnamese ? 
                    "\n⚠️ Người dùng chưa đăng nhập\n💡 Khuyến khích đăng nhập để trải nghiệm đầy đủ\n" :
                    "\n⚠️ User not logged in\n💡 Please login for full experience\n");
            }
            
            // ===== 2. LỊCH SỬ BOOKING =====
            if (user != null && containsAny(msg, "booking", "lịch sử", "đã đặt", "vé", "history", "đơn", "order")) {
                data.append(isVietnamese ? "\n=== LỊCH SỬ ĐẶT VÉ ===\n" : "\n=== BOOKING HISTORY ===\n");
                List<Booking> bookings = userDao.getBookingHistoryByUserId(user.getId());
                
                if (bookings.isEmpty()) {
                    data.append(isVietnamese ? "❌ Chưa có booking nào.\n" : "❌ No bookings yet.\n");
                } else {
                    data.append(String.format("%s %d %s\n\n", 
                        isVietnamese ? "📊 Tổng:" : "📊 Total:",
                        bookings.size(),
                        isVietnamese ? "booking" : "bookings"));
                    
                    int count = 0;
                    for (Booking b : bookings) {
                        if (count >= 5) break;
                        
                        data.append(String.format("🎬 Booking #%d\n", b.getBookingID()));
                        data.append(String.format("   📅 %s: %s\n", 
                            isVietnamese ? "Ngày" : "Date",
                            dateFormat.format(b.getBookingDate())));
                        data.append(String.format("   💵 %s: %,.0f VNĐ\n",
                            isVietnamese ? "Tổng tiền" : "Total",
                            b.getTotalAmount()));
                        data.append(String.format("   📊 %s: %s\n",
                            isVietnamese ? "Trạng thái" : "Status",
                            b.getStatus()));
                        
                        if (b.getPaymentMethod() != null) {
                            data.append(String.format("   💳 %s: %s\n",
                                isVietnamese ? "Thanh toán" : "Payment",
                                b.getPaymentMethod().getMethodName()));
                        }
                        
                        List<BookingDetail> details = b.getBookingDetails();
                        if (details != null && !details.isEmpty()) {
                            BookingDetail firstDetail = details.get(0);
                            if (firstDetail.getShowtime() != null && firstDetail.getShowtime().getMovieId() != null) {
                                data.append(String.format("   🎥 %s: %s\n",
                                    isVietnamese ? "Phim" : "Movie",
                                    firstDetail.getShowtime().getMovieId().getTitle()));
                            }
                            if (firstDetail.getSeat() != null) {
                                data.append(String.format("   🪑 %s: %s",
                                    isVietnamese ? "Ghế" : "Seat",
                                    firstDetail.getSeat().getSeatNumber()));
                                if (firstDetail.getSeat().getRoom() != null) {
                                    data.append(String.format(" (%s %s)",
                                        isVietnamese ? "Phòng" : "Room",
                                        firstDetail.getSeat().getRoom().getRoomName()));
                                }
                                data.append("\n");
                            }
                        }
                        data.append("\n");
                        count++;
                    }
                }
            }
            
            // ===== 3. DANH SÁCH PHIM =====
            if (containsAny(msg, "phim", "movie", "movies", "film", "chiếu", "xem", "có gì", "danh sách", "list", "what", "show")) {
                data.append(isVietnamese ? 
                    "\n=== DANH SÁCH PHIM (DATABASE) ===\n" : 
                    "\n=== MOVIE LIST (DATABASE) ===\n");
                
                List<Movie> movies = movieDao.getMovie();
                
                // Phim đang chiếu
                data.append(isVietnamese ? "\n🎬 ĐANG CHIẾU:\n" : "\n🎬 NOW SHOWING:\n");
                int nowCount = 0;
                for (Movie m : movies) {
                    if ("Now Showing".equalsIgnoreCase(m.getStatus())) {
                        data.append(String.format("• %s\n", m.getTitle()));
                        data.append(String.format("  ⏱️ %s: %d %s\n",
                            isVietnamese ? "Thời lượng" : "Duration",
                            m.getDuration(),
                            isVietnamese ? "phút" : "mins"));
                        
                        if (m.getDescription() != null && !m.getDescription().isEmpty()) {
                            String desc = m.getDescription().length() > 80
                                    ? m.getDescription().substring(0, 80) + "..." : m.getDescription();
                            data.append(String.format("  📝 %s\n", desc));
                        }
                        
                        // Check if has showtimes
                        try {
                            List<Showtime> showtimes = showtimeDao.getShowtimeByMovieId(m.getMovieId());
                            if (!showtimes.isEmpty()) {
                                data.append(String.format("  ✅ %s: %d %s\n",
                                    isVietnamese ? "Có suất chiếu" : "Has showtimes",
                                    showtimes.size(),
                                    isVietnamese ? "suất" : "times"));
                            } else {
                                data.append(String.format("  ⏳ %s\n",
                                    isVietnamese ? "Chưa có lịch chiếu" : "No schedule yet"));
                            }
                        } catch (Exception e) {
                            log("Error checking showtimes for movie: " + m.getMovieId());
                        }
                        
                        data.append("\n");
                        nowCount++;
                        if (nowCount >= 5) break; // Show max 5 movies
                    }
                }
                
                if (nowCount == 0) {
                    data.append(isVietnamese ? 
                        "  ❌ Không có phim nào đang chiếu\n" : 
                        "  ❌ No movies currently showing\n");
                }
                
                // Phim sắp chiếu
                data.append(isVietnamese ? "\n⭐ SẮP CHIẾU:\n" : "\n⭐ COMING SOON:\n");
                int comingCount = 0;
                for (Movie m : movies) {
                    if ("Coming Soon".equalsIgnoreCase(m.getStatus())) {
                        data.append(String.format("• %s - %d %s",
                            m.getTitle(),
                            m.getDuration(),
                            isVietnamese ? "phút" : "mins"));
                        
                        if (m.getReleaseDate() != null) {
                            SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
                            data.append(String.format(" (📅 %s)", sdf.format(m.getReleaseDate())));
                        }
                        data.append("\n");
                        
                        comingCount++;
                        if (comingCount >= 5) break;
                    }
                }
                
                if (comingCount == 0) {
                    data.append(isVietnamese ? 
                        "  ❌ Không có phim nào sắp chiếu\n" : 
                        "  ❌ No upcoming movies\n");
                }
            }
            
            // ===== 4. SUẤT CHIẾU =====
            if (containsAny(msg, "suất", "showtime", "showtimes", "giờ", "lịch chiếu", "bao giờ", "when", "time", "schedule")) {
                data.append(isVietnamese ? "\n=== SUẤT CHIẾU ===\n" : "\n=== SHOWTIMES ===\n");
                
                List<Movie> movies = movieDao.getMovie();
                Movie targetMovie = null;
                
                // Improved movie search with fuzzy matching
                String searchQuery = msg;
                double bestScore = 0;
                
                for (Movie m : movies) {
                    String movieTitle = m.getTitle().toLowerCase();
                    
                    // Exact match
                    if (searchQuery.contains(movieTitle) || movieTitle.contains(searchQuery)) {
                        targetMovie = m;
                        break;
                    }
                    
                    // Fuzzy match - check word overlap
                    String[] queryWords = searchQuery.split("\\s+");
                    String[] titleWords = movieTitle.split("\\s+");
                    int matchCount = 0;
                    
                    for (String qWord : queryWords) {
                        if (qWord.length() < 3) continue; // Skip short words
                        for (String tWord : titleWords) {
                            if (tWord.contains(qWord) || qWord.contains(tWord)) {
                                matchCount++;
                            }
                        }
                    }
                    
                    double score = (double) matchCount / Math.max(queryWords.length, titleWords.length);
                    if (score > bestScore && score > 0.3) { // 30% threshold
                        bestScore = score;
                        targetMovie = m;
                    }
                }
                
                if (targetMovie != null) {
                    List<Showtime> showtimes = showtimeDao.getShowtimeByMovieId(targetMovie.getMovieId());
                    
                    if (showtimes.isEmpty()) {
                        data.append(String.format(isVietnamese ? 
                            "⚠️ Phim '%s' hiện chưa có lịch chiếu cụ thể.\n\n" :
                            "⚠️ Movie '%s' has no scheduled showtimes yet.\n\n",
                            targetMovie.getTitle()));
                        
                        // Provide helpful info
                        data.append(isVietnamese ?
                            "📋 Thông tin phim:\n" :
                            "📋 Movie information:\n");
                        data.append(String.format("   🎬 %s: %s\n",
                            isVietnamese ? "Tên" : "Title",
                            targetMovie.getTitle()));
                        data.append(String.format("   ⏱️ %s: %d %s\n",
                            isVietnamese ? "Thời lượng" : "Duration",
                            targetMovie.getDuration(),
                            isVietnamese ? "phút" : "minutes"));
                        data.append(String.format("   📊 %s: %s\n",
                            isVietnamese ? "Trạng thái" : "Status",
                            targetMovie.getStatus()));
                        
                        if (targetMovie.getDescription() != null && !targetMovie.getDescription().isEmpty()) {
                            data.append(String.format("   📝 %s: %s\n",
                                isVietnamese ? "Mô tả" : "Description",
                                targetMovie.getDescription().substring(0, Math.min(100, targetMovie.getDescription().length())) + "..."));
                        }
                        
                        data.append(isVietnamese ?
                            "\n💡 Lịch chiếu sẽ được cập nhật sớm. Vui lòng:\n" +
                            "   • Quay lại sau\n" +
                            "   • Hoặc liên hệ quầy vé để biết thêm chi tiết\n" :
                            "\n💡 Showtimes will be updated soon. Please:\n" +
                            "   • Check back later\n" +
                            "   • Or contact the ticket counter for more details\n");
                    } else {
                        data.append(String.format(isVietnamese ?
                            "🎬 Lịch chiếu '%s' (%d suất):\n\n" :
                            "🎬 Showtimes for '%s' (%d shows):\n\n",
                            targetMovie.getTitle(),
                            showtimes.size()));
                        
                        for (Showtime st : showtimes) {
                            data.append(String.format("📍 %s %d\n",
                                    isVietnamese ? "Phòng" : "Room",
                                    st.getRoomId()));
                            data.append(String.format("   🕐 %s: %s\n",
                                    isVietnamese ? "Bắt đầu" : "Start",
                                    st.getStartTime() != null ? dateFormat.format(st.getStartTime()) : "N/A"));
                            data.append(String.format("   🕐 %s: %s\n",
                                    isVietnamese ? "Kết thúc" : "End",
                                    st.getEndTime() != null ? dateFormat.format(st.getEndTime()) : "N/A"));
                            data.append("\n");
                        }
                    }
                } else {
                    // Movie not found - show available movies
                    data.append(isVietnamese ?
                        "⚠️ Không tìm thấy phim trong câu hỏi của bạn.\n\n" :
                        "⚠️ Could not find that movie in your question.\n\n");
                    
                    data.append(isVietnamese ?
                        "📋 Các phim CÓ SUẤT CHIẾU hiện tại:\n" :
                        "📋 Movies WITH SHOWTIMES currently:\n");
                    
                    boolean foundAny = false;
                    for (Movie m : movies) {
                        if ("Now Showing".equalsIgnoreCase(m.getStatus())) {
                            List<Showtime> showtimes = showtimeDao.getShowtimeByMovieId(m.getMovieId());
                            if (!showtimes.isEmpty()) {
                                data.append(String.format("• %s (%d %s)\n",
                                    m.getTitle(),
                                    m.getDuration(),
                                    isVietnamese ? "phút" : "mins"));
                                foundAny = true;
                            }
                        }
                    }
                    
                    if (!foundAny) {
                        data.append(isVietnamese ?
                            "  ❌ Hiện không có phim nào có suất chiếu\n" :
                            "  ❌ No movies have showtimes currently\n");
                    }
                    
                    data.append(isVietnamese ?
                        "\n💡 Hỏi lại với tên phim cụ thể ở trên nhé!\n" :
                        "\n💡 Ask again with specific movie name above!\n");
                }
            }
            
            // ===== 5. THÔNG TIN GHẾ =====
            if (containsAny(msg, "ghế", "seat", "seats", "chỗ", "ngồi", "vip", "thường", "regular")) {
                data.append(isVietnamese ? "\n=== THÔNG TIN GHẾ ===\n" : "\n=== SEAT INFORMATION ===\n");
                data.append(String.format("🪑 %s:\n", isVietnamese ? "Loại ghế" : "Seat types"));
                data.append(String.format("• %s: %s\n",
                    isVietnamese ? "Ghế THƯỜNG" : "REGULAR seats",
                    isVietnamese ? "Giá cơ bản, vị trí phổ thông" : "Basic price, standard position"));
                data.append(String.format("• %s: %s\n\n",
                    isVietnamese ? "Ghế VIP" : "VIP seats",
                    isVietnamese ? "Giá cao hơn ~30%, vị trí đẹp, rộng rãi" : "~30% higher price, premium position, spacious"));
                
                data.append(String.format("💡 %s:\n", isVietnamese ? "Mẹo chọn ghế" : "Seat selection tips"));
                data.append(String.format("• %s\n",
                    isVietnamese ? "Hàng giữa (E-F) xem thoải mái nhất" : "Middle rows (E-F) are most comfortable"));
                data.append(String.format("• %s\n",
                    isVietnamese ? "Tránh hàng đầu (gần màn hình quá)" : "Avoid front rows (too close to screen)"));
                data.append(String.format("• %s\n",
                    isVietnamese ? "Ghế giữa hàng tốt hơn ghế biên" : "Center seats better than side seats"));
            }
            
            // ===== 6. THANH TOÁN =====
            if (containsAny(msg, "thanh toán", "payment", "pay", "trả", "tiền", "giá", "price", "phương thức", "method", "cost")) {
                data.append(isVietnamese ? 
                    "\n=== PHƯƠNG THỨC THANH TOÁN ===\n" : 
                    "\n=== PAYMENT METHODS ===\n");
                
                List<model.PaymentMethod> methods = bookingDao.getListPayment();
                
                if (methods.isEmpty()) {
                    data.append(isVietnamese ? 
                        "❌ Chưa có phương thức thanh toán\n" : 
                        "❌ No payment methods available\n");
                } else {
                    for (model.PaymentMethod pm : methods) {
                        data.append(String.format("💳 %s\n", pm.getMethodName()));
                        if (pm.getDescription() != null && !pm.getDescription().isEmpty()) {
                            data.append(String.format("   %s\n", pm.getDescription()));
                        }
                        data.append("\n");
                    }
                }
                
                data.append(String.format("💰 %s: %s\n",
                    isVietnamese ? "Giá vé" : "Ticket price",
                    isVietnamese ? "Tùy phim và loại ghế (40.000 - 150.000 VNĐ)" : 
                                   "Depends on movie and seat type (40,000 - 150,000 VND)"));
            }
            
            // ===== 7. CHỨC NĂNG ADMIN =====
            if (user != null && "Admin".equalsIgnoreCase(user.getRole())) {
                if (containsAny(msg, "admin", "quản lý", "thống kê", "manage", "statistics")) {
                    data.append(isVietnamese ? 
                        "\n=== CHỨC NĂNG ADMIN ===\n" : 
                        "\n=== ADMIN FEATURES ===\n");
                    data.append(String.format("🔧 %s:\n", 
                        isVietnamese ? "Bạn có quyền quản lý" : "You have access to"));
                    data.append(String.format("• %s: /moviemanage\n",
                        isVietnamese ? "Phim" : "Movies"));
                    data.append(String.format("• %s: /admin\n",
                        isVietnamese ? "User" : "Users"));
                    data.append(String.format("• %s\n",
                        isVietnamese ? "Xem tất cả booking" : "View all bookings"));
                    data.append(String.format("• %s\n",
                        isVietnamese ? "Thống kê doanh thu" : "Revenue statistics"));
                }
            }
            
        } catch (Exception e) {
            log("❌ Database error: " + e.getMessage());
            e.printStackTrace();
            data.append(isVietnamese ? 
                "\n⚠️ [Một số dữ liệu không lấy được từ database]\n" :
                "\n⚠️ [Some data could not be retrieved from database]\n");
        }
        
        return data.toString();
    }
    
    private boolean containsAny(String text, String... keywords) {
        for (String kw : keywords) {
            if (text.contains(kw)) {
                return true;
            }
        }
        return false;
    }
    
    private String callGroqAI(String userMessage, User user, String databaseContext, String language) {
        try {
            URL url = new URL(GROQ_API_URL);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setRequestProperty("Authorization", "Bearer " + GROQ_API_KEY);
            conn.setDoOutput(true);
            conn.setConnectTimeout(15000);
            conn.setReadTimeout(15000);
            
            String fullContext = SYSTEM_PROMPT;
            
            // Thêm instruction ngôn ngữ rõ ràng
            fullContext += String.format("\n\n🌐 DETECTED LANGUAGE: %s\n", 
                "vi".equals(language) ? "VIETNAMESE - Reply in Vietnamese" : "ENGLISH - Reply in English");
            fullContext += "IMPORTANT: Match your response language to the user's question language!\n";
            
            if (user != null) {
                fullContext += String.format("\n\n👤 User: %s (Balance: %,.0f VNĐ)\n",
                        user.getFullName(), user.getBalance());
            } else {
                fullContext += "vi".equals(language) ?
                    "\n\n⚠️ User chưa đăng nhập - khuyến khích login\n" :
                    "\n\n⚠️ User not logged in - encourage login\n";
            }
            
            fullContext += "vi".equals(language) ?
                "\n=== DỮ LIỆU TỪ DATABASE ===" :
                "\n=== DATA FROM DATABASE ===";
            fullContext += databaseContext;
            
            JSONObject requestBody = new JSONObject();
            requestBody.put("model", MODEL);
            requestBody.put("temperature", TEMPERATURE);
            requestBody.put("max_tokens", MAX_TOKENS);
            
            JSONArray messages = new JSONArray();
            messages.put(new JSONObject().put("role", "system").put("content", fullContext));
            messages.put(new JSONObject().put("role", "user").put("content", userMessage));
            
            requestBody.put("messages", messages);
            
            try (OutputStream os = conn.getOutputStream()) {
                byte[] input = requestBody.toString().getBytes("utf-8");
                os.write(input, 0, input.length);
            }
            
            int code = conn.getResponseCode();
            if (code == HttpURLConnection.HTTP_OK) {
                BufferedReader in = new BufferedReader(
                        new InputStreamReader(conn.getInputStream(), "utf-8"));
                StringBuilder resp = new StringBuilder();
                String line;
                while ((line = in.readLine()) != null) {
                    resp.append(line);
                }
                in.close();
                
                JSONObject json = new JSONObject(resp.toString());
                String reply = json.getJSONArray("choices")
                        .getJSONObject(0)
                        .getJSONObject("message")
                        .getString("content");
                
                log("✅ AI responded successfully");
                return reply;
            } else {
                log("❌ API Error: " + code);
                return "vi".equals(language) ?
                    "AI đang bận, thử lại sau! 🤖" :
                    "AI is busy, try again later! 🤖";
            }
        } catch (Exception e) {
            log("❌ AI Error: " + e.getMessage());
            e.printStackTrace();
            return "vi".equals(language) ?
                "Lỗi kết nối AI! 😅" :
                "AI connection error! 😅";
        }
    }
    
    private void sendError(PrintWriter out, String msg) {
        JSONObject err = new JSONObject();
        err.put("response", msg);
        err.put("status", "error");
        err.put("timestamp", System.currentTimeMillis());
        out.print(err.toString());
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("home");
    }
    
    @Override
    public String getServletInfo() {
        return "AI Chat with REAL Database Integration & Multilingual Support";
    }
}