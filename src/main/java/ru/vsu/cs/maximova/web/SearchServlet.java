package ru.vsu.cs.maximova.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import ru.vsu.cs.maximova.ex.ValidationException;

import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;

@WebServlet("/search")
public class SearchServlet extends BaseServlet {

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        String checkIn = request.getParameter("checkIn");
        String checkOut = request.getParameter("checkOut");
        String guestsCount = request.getParameter("guestsCount");

        request.setAttribute("checkIn", checkIn);
        request.setAttribute("checkOut", checkOut);
        request.setAttribute("guestsCount", guestsCount);
        request.setAttribute("today", LocalDate.now().toString());

        if (checkIn != null &&
                checkOut != null &&
                guestsCount != null) {

            try {
                request.setAttribute(
                        "rooms",
                        bookingService.findAvailableRooms(
                                LocalDate.parse(checkIn),
                                LocalDate.parse(checkOut),
                                Integer.parseInt(guestsCount)
                        )
                );

                request.setAttribute("searched", true);

            } catch (ValidationException e) {
                request.setAttribute("error", e.getMessage());

            } catch (DateTimeParseException |
                     NumberFormatException e) {

                request.setAttribute(
                        "error",
                        "Некорректные параметры поиска"
                );
            }
        }

        request.getRequestDispatcher("/WEB-INF/views/search.jsp")
                .forward(request, response);
    }
}
