/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import DAO.DetailDAO1;
import DAO.GenreDAO1;
import DAO.RoomDAO1;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.util.List;
import model.Detail1;
import model.Genre1;
import model.Room1;

/**
 *
 * @author ADMIN
 */
@WebServlet(name = "DetailServlet", urlPatterns = {"/detail"})
public class DetailServlet1 extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet DetailServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet DetailServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        DetailDAO1 dao = new DetailDAO1();

        if (action == null) {
            action = "all";
            System.out.println("ID nhận được: " + request.getParameter("id"));
        }
        switch (action) {
            case "all":
                List<Detail1> list = dao.getAll();
                request.setAttribute("listDetail", list);
                request.getRequestDispatcher("Detail1.jsp").forward(request, response);
                break;
            case "detail":
                int movieId = Integer.parseInt(request.getParameter("id"));
                Detail1 p = dao.getDetailById(movieId);
                request.setAttribute("Detail", p);
                request.getRequestDispatcher("Detail1.jsp").forward(request, response);
                break;
            case "add":
                GenreDAO1 genreDao = new GenreDAO1();
                RoomDAO1 roomDao = new RoomDAO1();
                List<Genre1> listGenre = genreDao.getAllGenre();
                List<Room1> listRoom = roomDao.getAllRoom();
                // Gửi sang JSP
                request.setAttribute("listGenre", listGenre);
                request.setAttribute("listRoom", listRoom);
                request.getRequestDispatcher("Create1.jsp").forward(request, response);
                break;
            case "delete": // ✅ Show xác nhận xóa
                int id = Integer.parseInt(request.getParameter("id"));
                Detail1 d = dao.getDetailById(id);
                request.setAttribute("Detail", d);
                request.getRequestDispatcher("Delete1.jsp").forward(request, response);
                break;

            case "update":
                int idU = Integer.parseInt(request.getParameter("id"));
                Detail1 pU = dao.getDetailById(idU);
                GenreDAO1 genreDaoU = new GenreDAO1();
                RoomDAO1 roomDaoU = new RoomDAO1();
                List<Genre1> listGenreU = genreDaoU.getAllGenre();
                List<Room1> listRoomU = roomDaoU.getAllRoom();

                // ✅ Lấy danh sách GenreID đã chọn của phim này
                List<Integer> selectedGenres = dao.getGenreIdsByMovieId(idU);
                request.setAttribute("Detail", pU);
                request.setAttribute("listGenre", listGenreU);
                request.setAttribute("listRoom", listRoomU);
                request.setAttribute("selectedGenres", selectedGenres);

                request.getRequestDispatcher("Update1.jsp").forward(request, response);
                break;

            default:
                response.sendRedirect("moviemanage");
                break;
        }
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        DetailDAO1 dao = new DetailDAO1();
        String action = request.getParameter("action");
        if (action == null) {
            action = "all";
        }
        switch (action) {
            case "add":
                String title = request.getParameter("dTitle");
                String description = request.getParameter("dDescription");
                String status = request.getParameter("dStatus");
                String startTime = request.getParameter("dStartTime");
                String endTime = request.getParameter("dEndTime");
                String poster = request.getParameter("dPoster");
                String[] genreIds = request.getParameterValues("dGenre");

                int duration = 0;
                int roomid = 0;
                try {
                    duration = Integer.parseInt(request.getParameter("dDuration"));
                    roomid = Integer.parseInt(request.getParameter("dRoomID"));
                } catch (NumberFormatException e) {
                    System.out.println("❌ Lỗi chuyển đổi số: " + e.getMessage());
                    GenreDAO1 genreDao = new GenreDAO1();
                    RoomDAO1 roomDao = new RoomDAO1();
                    request.setAttribute("listGenre", genreDao.getAllGenre());
                    request.setAttribute("listRoom", roomDao.getAllRoom());
                    request.setAttribute("error", "❌ Dữ liệu không hợp lệ! Vui lòng kiểm tra lại thời lượng và phòng chiếu.");
                    request.getRequestDispatcher("Create1").forward(request, response);
                    return;
                }

                String res = dao.insert(title, genreIds, description, duration, roomid, status, startTime, endTime, poster);
                if (res == null) {
                    response.sendRedirect("moviemanage");
                } else {
                    GenreDAO1 genreDao = new GenreDAO1();
                    RoomDAO1 roomDao = new RoomDAO1();

                    // ✅ Giữ lại dữ liệu đã nhập
                    request.setAttribute("listGenre", genreDao.getAllGenre());
                    request.setAttribute("listRoom", roomDao.getAllRoom());
                    request.setAttribute("dTitle", title);
                    request.setAttribute("dDescription", description);
                    request.setAttribute("dDuration", duration);
                    request.setAttribute("dRoomID", roomid);
                    request.setAttribute("dStatus", status);
                    request.setAttribute("dStartTime", startTime);
                    request.setAttribute("dEndTime", endTime);
                    request.setAttribute("dPoster", poster);

                    // ✅ Chuyển genreIds thành List<Integer>
                    List<Integer> selectedGenres = new java.util.ArrayList<>();
                    if (genreIds != null) {
                        for (String gid : genreIds) {
                            try {
                                selectedGenres.add(Integer.parseInt(gid));
                            } catch (NumberFormatException ignored) {
                            }
                        }
                    }
                    request.setAttribute("selectedGenres", selectedGenres);

                    // ✅ QUAN TRỌNG: Dùng thông báo lỗi CHI TIẾT từ DAO
                    request.setAttribute("error", res); // ← Đây là thông báo chi tiết

                    System.out.println("=== [SERVLET] Gửi lỗi chi tiết về JSP ===");
                    System.out.println(res);

                    request.getRequestDispatcher("Create1.jsp").forward(request, response);
                }
                break;

            case "delete":
                int id = Integer.parseInt(request.getParameter("pId"));
                Boolean resDelete = dao.deleteMovie(id);
                if (resDelete) {
                    System.out.println("✅ Xóa thành công phim ID: " + id);
                    response.sendRedirect("moviemanage");
                } else {
                    System.out.println("❌ Xóa thất bại!");
                    request.setAttribute("error", "Không thể xóa phim!");
                    request.getRequestDispatcher("Delete1.jsp").forward(request, response);
                }
                break;

            case "update":
                int movieid = Integer.parseInt(request.getParameter("dMovieId"));
                String titleU = request.getParameter("dTitle");
                String[] genreU = request.getParameterValues("dGenre");
                String descriptionU = request.getParameter("dDescription");
                int durationU = Integer.parseInt(request.getParameter("dDuration"));
                int roomidU = Integer.parseInt(request.getParameter("dRoomId"));
                String statusU = request.getParameter("dStatus");
                String starttimeU = request.getParameter("dStartTime");
                String endtimeU = request.getParameter("dEndTime");
                String posterU = request.getParameter("dPoster");

                String resUpdate = dao.update(movieid, titleU, genreU, descriptionU, durationU,
                        roomidU, statusU, starttimeU, endtimeU, posterU);

                if (resUpdate == null) {
                    response.sendRedirect("moviemanage");
                } else {
                    Detail1 pU = dao.getDetailById(movieid);
                    GenreDAO1 genreDaoU = new GenreDAO1();
                    RoomDAO1 roomDaoU = new RoomDAO1();
                    List<Integer> selectedGenres = dao.getGenreIdsByMovieId(movieid);

                    request.setAttribute("Detail", pU);
                    request.setAttribute("listGenre", genreDaoU.getAllGenre());
                    request.setAttribute("listRoom", roomDaoU.getAllRoom());
                    request.setAttribute("selectedGenres", selectedGenres);
                    request.setAttribute("error", resUpdate);
                    request.getRequestDispatcher("Update1.jsp").forward(request, response);
                }
                break;

            default:
                System.out.println("⚠️ Không có action hợp lệ trong doPost: " + action);
                response.sendRedirect("moviemanage");
                break;
        }
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
