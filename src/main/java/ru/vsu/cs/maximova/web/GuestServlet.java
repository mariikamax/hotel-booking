package ru.vsu.cs.maximova.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import ru.vsu.cs.maximova.ex.ValidationException;
import ru.vsu.cs.maximova.ex.EntityNotFoundException;

import java.io.IOException;
import java.util.UUID;

@WebServlet("/guests")
public class GuestServlet extends BaseServlet {

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        request.setAttribute(
                "guests",
                guestService.getAllGuests()
        );

        request.getRequestDispatcher(
                "/WEB-INF/views/guests.jsp"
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
                addGuest(request);

            } else if ("delete".equals(action)) {
                deleteGuest(request);

            } else {
                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Неизвестное действие"
                );
                return;
            }

            response.sendRedirect(
                    request.getContextPath() + "/guests"
            );

        } catch (ValidationException |
                 EntityNotFoundException e) {

            request.setAttribute("error", e.getMessage());
            doGet(request, response);

        } catch (IllegalArgumentException e) {

            request.setAttribute(
                    "error",
                    "Некорректные данные гостя"
            );

            doGet(request, response);
        }
    }

    private void addGuest(HttpServletRequest request) {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        guestService.createGuest(name, email, phone);
    }

    private void deleteGuest(HttpServletRequest request) {

        UUID id = UUID.fromString(
                request.getParameter("id")
        );

        guestService.deleteGuest(id);
    }
}
