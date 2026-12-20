package ru.vsu.cs.maximova.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;

import ru.vsu.cs.maximova.service.RoomService;
import ru.vsu.cs.maximova.service.GuestService;
import ru.vsu.cs.maximova.service.BookingService;

public abstract class BaseServlet extends HttpServlet {

    protected RoomService roomService;
    protected GuestService guestService;
    protected BookingService bookingService;

    @Override
    public void init() throws ServletException {
        super.init();

        roomService = (RoomService)
                getServletContext().getAttribute("roomService");

        guestService = (GuestService)
                getServletContext().getAttribute("guestService");

        bookingService = (BookingService)
                getServletContext().getAttribute("bookingService");

        if (roomService == null ||
                guestService == null ||
                bookingService == null) {
            throw new ServletException(
                    "Сервисы приложения не инициализированы"
            );
        }
    }
}
