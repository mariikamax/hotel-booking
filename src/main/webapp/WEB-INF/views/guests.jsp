
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Управление гостями</title>
</head>
<body>

<h1>Управление гостями</h1>

<nav>
    <a href="${pageContext.request.contextPath}/rooms">
        Все номера
    </a>
    |
    <a href="${pageContext.request.contextPath}/search">
        Поиск свободных номеров
    </a>
    |
    <a href="${pageContext.request.contextPath}/bookings">
        Бронирования
    </a>
</nav>

<c:if test="${not empty error}">
    <p style="color: red;">
        <c:out value="${error}"/>
    </p>
</c:if>

<h2>Регистрация гостя</h2>

<form method="post"
      action="${pageContext.request.contextPath}/guests">

    <input type="hidden" name="action" value="add">

    <label>Имя:</label>
    <input type="text" name="name" required>

    <label>Электронная почта:</label>
    <input type="email" name="email" required>

    <label>Телефон:</label>
    <input type="tel" name="phone" required>

    <button type="submit">Добавить гостя</button>

</form>

<h2>Список гостей</h2>

<c:choose>
    <c:when test="${empty guests}">
        <p>Гости пока не зарегистрированы.</p>
    </c:when>

    <c:otherwise>
        <table border="1" cellpadding="8">
            <thead>
                <tr>
                    <th>Имя</th>
                    <th>Электронная почта</th>
                    <th>Телефон</th>
                    <th>Действия</th>
                </tr>
            </thead>

            <tbody>
                <c:forEach var="guest" items="${guests}">
                    <tr>
                        <td>
                            <c:out value="${guest.name}"/>
                        </td>
                        <td>
                            <c:out value="${guest.email}"/>
                        </td>
                        <td>
                            <c:out value="${guest.phone}"/>
                        </td>
                        <td>
                            <form method="post"
                                  action="${pageContext.request.contextPath}/guests">

                                <input type="hidden"
                                       name="action"
                                       value="delete">

                                <input type="hidden"
                                       name="id"
                                       value="${guest.id}">

                                <button type="submit"
                                        onclick="return confirm('Удалить гостя?')">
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
