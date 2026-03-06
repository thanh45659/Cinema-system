/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import DAO.MovieDAO;
import DAO.ShowtimeDAO;
import DAO.seatDAO;
import model.Movie;
import model.Room;
import model.Seat;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import model.Showtime;

/**
 *
 * @author ADMIN
 */
@WebServlet(name = "seatServlet", urlPatterns = {"/selectSeat"})
public class seatServlet extends HttpServlet {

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
            out.println("<title>Servlet seatServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet seatServlet at " + request.getContextPath() + "</h1>");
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
        seatDAO seatDAO = new seatDAO();
        MovieDAO mdao = new MovieDAO();
        ShowtimeDAO stimedao= new ShowtimeDAO();
        int roomid = Integer.parseInt(request.getParameter("RoomID"));
        int showtimeid = Integer.parseInt(request.getParameter("ShowtimeID"));
        int movieID = Integer.parseInt(request.getParameter("MovieID"));
        Movie movie = mdao.getMovieById(movieID);
        Showtime showtime = stimedao.getShowtimeById(showtimeid, movieID);
        String nameMovie = movie.getTitle();
         
         request.setAttribute("roomID", roomid);
         request.setAttribute("movieName", nameMovie);
        if (request.getAttribute("roomID") == null) {
            response.sendRedirect("selectSeat");
        }
        List<Seat> listSeat = seatDAO.getAvailableSeatsByShowtime(showtimeid);
        List<Room> listRoom = seatDAO.getListRoom();
        request.setAttribute("showtime", showtime);
        request.setAttribute("seats", listSeat);
        request.setAttribute("Rooms", listRoom);
        request.setAttribute("movieId", movieID);
        request.getRequestDispatcher("selectSeat.jsp").forward(request, response);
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
