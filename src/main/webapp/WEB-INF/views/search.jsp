
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Поиск свободных номеров</title>
</head>
<body>

<h1>Поиск свободных номеров</h1>

<nav>
    <a href="${pageContext.request.contextPath}/rooms">
        Все номера
    </a>
    |
    <a href="${pageContext.request.contextPath}/bookings">
        Бронирования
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

<form method="get"
      action="${pageContext.request.contextPath}/search">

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

    <button type="submit">Найти номера</button>

</form>

<c:if test="${searched}">

    <h2>Результаты поиска</h2>

    <c:choose>
        <c:when test="${empty rooms}">
            <p>Свободных номеров на выбранные даты нет.</p>
        </c:when>

        <c:otherwise>
            <table border="1" cellpadding="8">
                <thead>
                    <tr>
                        <th>Номер</th>
                        <th>Тип</th>
                        <th>Цена за ночь</th>
                        <th>Вместимость</th>
                        <th>Действия</th>
                    </tr>
                </thead>

                <tbody>
                    <c:forEach var="room" items="${rooms}">
                        <tr>
                            <td>
                                <c:out value="${room.number}"/>
                            </td>

                            <td>
                                <c:out value="${room.type}"/>
                            </td>

                            <td>
                                <c:out value="${room.pricePerNight}"/>
                            </td>

                            <td>
                                <c:out value="${room.capacity}"/>
                            </td>

                            <td>
                                <c:url var="bookingUrl" value="/bookings">
                                    <c:param name="roomId" value="${room.id}"/>
                                    <c:param name="checkIn" value="${checkIn}"/>
                                    <c:param name="checkOut" value="${checkOut}"/>
                                    <c:param name="guestsCount" value="${guestsCount}"/>
                                </c:url>

                                <a href="${bookingUrl}">
                                    Забронировать
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>

</c:if>

</body>
</html>
