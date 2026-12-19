
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Управление номерами</title>
</head>
<body>

<h1>Управление номерами отеля</h1>

<a href="${pageContext.request.contextPath}/search">
    Поиск свободных номеров
</a>
<a href="${pageContext.request.contextPath}/bookings">
    Бронирования
</a>

<c:if test="${not empty error}">
    <p style="color: red;">
        <c:out value="${error}"/>
    </p>
</c:if>

<h2>Добавление номера</h2>

<form method="post"
      action="${pageContext.request.contextPath}/rooms">

    <input type="hidden" name="action" value="add">

    <label>Номер комнаты:</label>
    <input type="number" name="number" min="1" required>

    <label>Тип:</label>
    <select name="type" required>
        <c:forEach var="type" items="${roomTypes}">
            <option value="${type}">
                <c:out value="${type}"/>
            </option>
        </c:forEach>
    </select>

    <label>Цена за ночь:</label>
    <input type="number" name="pricePerNight"
           min="0.01" step="0.01" required>

    <label>Вместимость:</label>
    <input type="number" name="capacity" min="1" required>

    <button type="submit">Добавить</button>

</form>

<h2>Список номеров</h2>

<c:choose>
    <c:when test="${empty rooms}">
        <p>Номера пока не добавлены.</p>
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
                        <td><c:out value="${room.number}"/></td>
                        <td><c:out value="${room.type}"/></td>
                        <td><c:out value="${room.pricePerNight}"/></td>
                        <td><c:out value="${room.capacity}"/></td>
                        <td>
                            <form method="post"
                                  action="${pageContext.request.contextPath}/rooms">

                                <input type="hidden"
                                       name="action"
                                       value="delete">

                                <input type="hidden"
                                       name="id"
                                       value="${room.id}">

                                <button type="submit"
                                        onclick="return confirm('Удалить номер?')">
                                    Удалить
                                </button>

                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:otherwise>
</c:choose>

</body>
</html>
