package ru.vsu.cs.maximova.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import ru.vsu.cs.maximova.ex.ValidationException;
import ru.vsu.cs.maximova.ex.EntityNotFoundException;

import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.UUID;

@WebServlet("/bookings")
public class BookingServlet extends BaseServlet {

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        request.setAttribute(
                "bookings",
                bookingService.getAllBookings()
        );

        request.setAttribute(
                "guests",
                guestService.getAllGuests()
        );

        request.setAttribute(
                "rooms",
                roomService.getAllRooms()
        );

        request.setAttribute(
                "today",
                LocalDate.now().toString()
        );

        request.setAttribute(
                "selectedRoomId",
                request.getParameter("roomId")
        );

        request.setAttribute(
                "selectedGuestId",
                request.getParameter("guestId")
        );

        request.setAttribute(
                "checkIn",
                request.getParameter("checkIn")
        );

        request.setAttribute(
                "checkOut",
                request.getParameter("checkOut")
        );

        request.setAttribute(
                "guestsCount",
                request.getParameter("guestsCount")
        );

        request.getRequestDispatcher(
                "/WEB-INF/views/bookings.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        try {
            if ("add".equals(action)) {

                createBooking(request);

            } else if ("cancel".equals(action)) {

                bookingService.cancelBooking(
                        UUID.fromString(
                                request.getParameter("id")
                        )
                );

            } else if ("complete".equals(action)) {

                bookingService.completeBooking(
                        UUID.fromString(
                                request.getParameter("id")
                        )
                );

            } else {

                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Неизвестное действие"
                );

                return;
            }

            response.sendRedirect(
                    request.getContextPath() + "/bookings"
            );

        } catch (ValidationException |
                 EntityNotFoundException e) {

            request.setAttribute("error", e.getMessage());

            doGet(request, response);

        } catch (IllegalArgumentException |
                 DateTimeParseException e) {

            request.setAttribute(
                    "error",
                    "Некорректные данные бронирования"
            );

            doGet(request, response);
        }
    }

    private void createBooking(HttpServletRequest request) {

        UUID guestId = UUID.fromString(
                requiredParameter(request, "guestId")
        );

        UUID roomId = UUID.fromString(
                requiredParameter(request, "roomId")
        );

        LocalDate checkIn = LocalDate.parse(
                requiredParameter(request, "checkIn")
        );

        LocalDate checkOut = LocalDate.parse(
                requiredParameter(request, "checkOut")
        );

        int guestsCount = Integer.parseInt(
                requiredParameter(request, "guestsCount")
        );

        bookingService.createBooking(
                guestId,
                roomId,
                checkIn,
                checkOut,
                guestsCount
        );
    }

    private String requiredParameter(
            HttpServletRequest request,
            String name
    ) {
        String value = request.getParameter(name);

        if (value == null || value.isBlank()) {
            throw new IllegalArgumentException(
                    "Отсутствует обязательный параметр: " + name
            );
        }

        return value;
    }
}
