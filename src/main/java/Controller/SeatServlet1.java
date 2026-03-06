/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import DAO.MovieDAO1;
import DAO.SeatDAO1;
import DAO.ShowtimeDAO1;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import model.Movie1;
import model.Seat1;

/**
 *
 * @author ADMIN
 */
@WebServlet(name = "SeatServlet", urlPatterns = {"/seat"})
public class SeatServlet1 extends HttpServlet {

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
            out.println("<title>Servlet SeatServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet SeatServlet at " + request.getContextPath() + "</h1>");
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
        String roomId_raw = request.getParameter("roomid");
        String movieId_raw = request.getParameter("movieid");

        int roomId = 1;
        int movieId = 0;

        if (roomId_raw != null) {
            try {
                roomId = Integer.parseInt(roomId_raw);
            } catch (NumberFormatException e) {
                roomId = 1;
            }
        }

        if (movieId_raw != null) {
            try {
                movieId = Integer.parseInt(movieId_raw);
            } catch (NumberFormatException e) {
                movieId = 0;
            }
        }

        SeatDAO1 seatDao = new SeatDAO1();
        ShowtimeDAO1 showtimeDao = new ShowtimeDAO1();
        MovieDAO1 movieDao = new MovieDAO1();
        List<Seat1> listSeats;

        // Lấy showtimeId
        int showtimeId = 0;
        if (movieId > 0) {
            showtimeId = showtimeDao.getShowtimeByMovieAndRoom(movieId, roomId);
        }

        // Lấy ghế theo showtime
        if (showtimeId > 0) {
            listSeats = seatDao.getSeatsByShowtime(showtimeId, roomId);
        } else {
            listSeats = seatDao.getSeatsByRoom(roomId);
        }

        String movieName = "";
        if (movieId > 0) {
            List<Movie1> movies = movieDao.getMoviesByRoom(roomId);
            for (Movie1 m : movies) {
                if (m.getMovieId() == movieId) {
                    movieName = m.getTitle();  // Sửa từ getMovieName() sang getTitle()
                    break;
                }
            }
        }

        request.setAttribute("listSeat", listSeats);
        request.setAttribute("roomid", roomId);
        request.setAttribute("movieid", movieId);
        request.setAttribute("showtimeid", showtimeId);  // THÊM MỚI
        request.setAttribute("movieName", movieName);
        request.getRequestDispatcher("Seat1.jsp").forward(request, response);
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
        String action = request.getParameter("action");
        if ("update".equals(action)) {
            try {
                int roomId = Integer.parseInt(request.getParameter("roomid"));
                int seatId = Integer.parseInt(request.getParameter("seatid"));  // Lấy seatId
                int price = Integer.parseInt(request.getParameter("price"));
                String status = request.getParameter("status");
                String movieId_raw = request.getParameter("movieid");
                String showtimeId_raw = request.getParameter("showtimeid");

                SeatDAO1 seatDao = new SeatDAO1();
                ShowtimeDAO1 showtimeDao = new ShowtimeDAO1();

                int showtimeId = 0;
                if (showtimeId_raw != null) {
                    showtimeId = Integer.parseInt(showtimeId_raw);
                }

                // Kiểm tra trạng thái hiện tại
                Seat1 currentSeat = seatDao.getSeatById(seatId);
                if (currentSeat != null) {
                    boolean isBooked = (showtimeId > 0) && showtimeDao.isSeatBooked(showtimeId, seatId);

                    if (isBooked && "Available".equals(status)) {
                        // Nếu ghế đang booked mà muốn chuyển thành Available -> hủy đặt
                        showtimeDao.cancelBookedSeat(showtimeId, seatId);
                    } else if (!isBooked && "Booked".equals(status)) {
                        // Nếu ghế đang Available mà muốn chuyển thành Booked -> đặt ghế
                        showtimeDao.bookSeat(showtimeId, seatId);
                    }

                    // Update giá & trạng thái trong bảng Seat
                    boolean success = seatDao.updateSeat(roomId, currentSeat.getSeatNumber(), price, status);
                    if (success) {
                        request.getSession().setAttribute("success", "Cập nhật ghế thành công!");
                    } else {
                        request.getSession().setAttribute("error", "Cập nhật thất bại!");
                    }
                }

                // Redirect về trang seat
                response.sendRedirect("seat?roomid=" + roomId
                        + (movieId_raw != null ? "&movieid=" + movieId_raw : ""));
                return;

            } catch (Exception e) {
                e.printStackTrace();
                request.getSession().setAttribute("error", "Có lỗi xảy ra: " + e.getMessage());
            }
        }
        doGet(request, response);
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
