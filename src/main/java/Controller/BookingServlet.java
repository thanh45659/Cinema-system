/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import DAO.BookingDAO;
import DAO.BookingDetailDAO;
import DAO.MovieDAO;
import DAO.ShowtimeDAO;
import DAO.seatDAO;
import model.Movie;
import model.PaymentMethod;
import model.Room;
import model.Seat;
import model.User;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.Date;
import java.util.List;
import model.Showtime;

/**
 * Nhận danh sách ghế được chọn, lưu vào session để xác nhận ở bước sau.
 *
 * @author ADMIN
 */
@WebServlet(name = "BookingServlet", urlPatterns = {"/booking"})
public class BookingServlet extends HttpServlet {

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
            out.println("<title>Servlet BookingServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet BookingServlet at " + request.getContextPath() + "</h1>");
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
        processRequest(request, response);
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
        seatDAO sdao = new seatDAO();
        BookingDAO bdao = new BookingDAO();
        MovieDAO mdao = new MovieDAO();

        // lấy dữ liệu từ form
            String seatNumber = request.getParameter("seatNumber");
            String[] selectedSeats = seatNumber.split(",");

        // lấy id phòng
        int roomID = Integer.parseInt(request.getParameter("roomID"));
        List<Room> list = sdao.getListRoom();

        //LẤY SHOWTIME VÀ MOVIEID
        int showTimeid = Integer.parseInt(request.getParameter("showtimeId"));
        int movieID = Integer.parseInt(request.getParameter("movieID"));
        Movie movie = mdao.getMovieById(movieID);
        ShowtimeDAO showtimeDAO = new ShowtimeDAO();
        Showtime showtime = showtimeDAO.getShowtimeById(showTimeid, movieID);

        // LIST PHƯƠNG THỨC THANH TOAN 
        List<PaymentMethod> mlist = bdao.getListPayment();

        // lấy tất cả ghế của phòng
        List<Seat> listSeat = sdao.getAvailableSeatsByShowtime(showTimeid);

        String nameMovie = movie.getTitle();
        String roomName = "";
        for (Room r : list) {
            if (r.getRoomID() == roomID) {
                roomName = r.getRoomName();
            }
        }
 
        request.setAttribute("movie", movie);
        request.setAttribute("showtime", showtime);
        request.setAttribute("seats", listSeat);
        request.setAttribute("listpaymentmethod", mlist);
        request.setAttribute("selectedSeats", selectedSeats);
        request.setAttribute("roomID", roomID);
        request.setAttribute("roomName", roomName);
        request.setAttribute("movieName", nameMovie);
        request.getRequestDispatcher("BookingConfirm.jsp").forward(request, response);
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
