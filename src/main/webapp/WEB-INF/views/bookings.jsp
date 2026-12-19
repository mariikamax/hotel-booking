
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Бронирование номеров</title>
</head>
<body>

<h1>Бронирование номеров</h1>

<nav>
    <a href="${pageContext.request.contextPath}/rooms">
        Все номера
    </a>
    |
    <a href="${pageContext.request.contextPath}/search">
        Поиск свободных номеров
    </a>
    |
    <a href="${pageContext.request.contextPath}/guests">
        Гости
    </a>
</nav>

<c:if test="${not empty error}">
    <p style="color: red;">
        <c:out value="${error}"/>
    </p>
</c:if>

<h2>Новое бронирование</h2>

<c:choose>
    <c:when test="${empty guests}">
        <p>
            Для бронирования необходимо
            <a href="${pageContext.request.contextPath}/guests">
                добавить гостя
            </a>.
        </p>
    </c:when>

    <c:when test="${empty rooms}">
        <p>
            Для бронирования необходимо
            <a href="${pageContext.request.contextPath}/rooms">
                добавить номер
            </a>.
        </p>
    </c:when>

    <c:otherwise>

        <form method="post"
              action="${pageContext.request.contextPath}/bookings">

            <input type="hidden" name="action" value="add">

            <label>Гость:</label>

            <select name="guestId" required>
                <c:forEach var="guest" items="${guests}">
                    <option value="${guest.id}"
                        ${guest.id.toString() eq selectedGuestId ? 'selected' : ''}>
                        <c:out value="${guest.name}"/>
                    </option>
                </c:forEach>
            </select>

            <label>Номер:</label>

            <select name="roomId" required>
                <c:forEach var="room" items="${rooms}">
                    <option value="${room.id}"
                        ${room.id.toString() eq selectedRoomId ? 'selected' : ''}>
                        <c:out value="${room.number}"/>
                        -
                        <c:out value="${room.type}"/>
                    </option>
                </c:forEach>
            </select>

            <label>Дата заезда:</label>
            <input type="date"
                   name="checkIn"
                   min="${today}"
                   value="<c:out value='${checkIn}'/>"
                   required>

            <label>Дата выезда:</label>
            <input type="date"
                   name="checkOut"
                   min="${today}"
                   value="<c:out value='${checkOut}'/>"
                   required>

            <label>Количество гостей:</label>
            <input type="number"
                   name="guestsCount"
                   min="1"
                   value="<c:out value='${guestsCount}'/>"
                   required>

            <button type="submit">
                Забронировать
            </button>

        </form>

    </c:otherwise>
</c:choose>

<h2>Список бронирований</h2>

<c:choose>
    <c:when test="${empty bookings}">
        <p>Бронирований пока нет.</p>
    </c:when>

    <c:otherwise>

        <table border="1" cellpadding="8">
            <thead>
                <tr>
                    <th>Гость</th>
                    <th>Номер</th>
                    <th>Дата заезда</th>
                    <th>Дата выезда</th>
                    <th>Количество гостей</th>
                    <th>Стоимость</th>
                    <th>Статус</th>
                    <th>Действия</th>
                </tr>
            </thead>

            <tbody>
                <c:forEach var="booking" items="${bookings}">
                    <tr>
                        <td>
                            <c:out value="${booking.guest.name}"/>
                        </td>

                        <td>
                            <c:out value="${booking.room.number}"/>
                        </td>

                        <td>
                            <c:out value="${booking.checkIn}"/>
                        </td>

                        <td>
                            <c:out value="${booking.checkOut}"/>
                        </td>

                        <td>
                            <c:out value="${booking.guestsCount}"/>
                        </td>

                        <td>
                            <c:out value="${booking.totalPrice}"/>
                        </td>

                        <td>
                            <c:choose>
                                <c:when test="${booking.status == 'ACTIVE'}">
                                    Активно
                                </c:when>

                                <c:when test="${booking.status == 'CANCELLED'}">
                                    Отменено
                                </c:when>

                                <c:when test="${booking.status == 'COMPLETED'}">
                                    Завершено
                                </c:when>

                                <c:otherwise>
                                    <c:out value="${booking.status}"/>
                                </c:otherwise>
                            </c:choose>
                        </td>

                        <td>
                            <c:if test="${booking.status == 'ACTIVE'}">

                                <form method="post"
                                      action="${pageContext.request.contextPath}/bookings">

                                    <input type="hidden"
                                           name="id"
                                           value="${booking.id}">

                                    <button type="submit"
                                            name="action"
                                            value="cancel"
                                            onclick="return confirm('Отменить бронирование?')">
                                        Отменить
                                    </button>

                                    <button type="submit"
                                            name="action"
                                            value="complete">
                                        Завершить
                                    </button>

                                </form>

                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

    </c:otherwise>
</c:choose>

</body>
</html>
