package ru.vsu.cs.maximova.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import ru.vsu.cs.maximova.entity.RoomType;
import ru.vsu.cs.maximova.ex.ValidationException;
import ru.vsu.cs.maximova.ex.EntityNotFoundException;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.UUID;

@WebServlet("/rooms")
public class RoomServlet extends BaseServlet {

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        request.setAttribute("rooms", roomService.getAllRooms());
        request.setAttribute("roomTypes", RoomType.values());

        request.getRequestDispatcher("/WEB-INF/views/rooms.jsp")
                .forward(request, response);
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
                addRoom(request);
            } else if ("delete".equals(action)) {
                deleteRoom(request);
            } else {
                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Неизвестное действие"
                );
                return;
            }

            response.sendRedirect(
                    request.getContextPath() + "/rooms"
            );

        } catch (ValidationException |
                 EntityNotFoundException e) {

            request.setAttribute("error", e.getMessage());
            doGet(request, response);

        } catch (IllegalArgumentException e) {

            request.setAttribute(
                    "error",
                    "Некорректные данные номера"
            );

            doGet(request, response);
        }
    }

    private void addRoom(HttpServletRequest request) {

        int number = Integer.parseInt(
                request.getParameter("number")
        );

        RoomType type = RoomType.valueOf(
                request.getParameter("type")
        );

        BigDecimal pricePerNight = new BigDecimal(
                request.getParameter("pricePerNight")
        );

        int capacity = Integer.parseInt(
                request.getParameter("capacity")
        );

        roomService.createRoom(
                number,
                type,
                pricePerNight,
                capacity
        );
    }

    private void deleteRoom(HttpServletRequest request) {

        UUID id = UUID.fromString(
                request.getParameter("id")
        );

        roomService.deleteRoom(id);
    }
}
