
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Управление номерами | Hotel Booking</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<%@ include file="../fragments/header.jspf" %>

<main class="container">

    <h1>Управление номерами</h1>

    <c:if test="${not empty error}">
        <div class="alert alert-error">
            <c:out value="${error}"/>
        </div>
    </c:if>

    <section class="card">

        <h2>Добавление номера</h2>

        <form method="post"
              action="${pageContext.request.contextPath}/rooms"
              class="form-grid">

            <input type="hidden" name="action" value="add">

            <div class="form-group">
                <label for="number">Номер комнаты</label>

                <input type="number"
                       id="number"
                       name="number"
                       min="1"
                       required>
            </div>

            <div class="form-group">
                <label for="type">Тип номера</label>

                <select id="type" name="type" required>

                    <c:forEach var="type" items="${roomTypes}">
                        <option value="${type}">
                            <c:out value="${type}"/>
                        </option>
                    </c:forEach>

                </select>
            </div>

            <div class="form-group">
                <label for="pricePerNight">Цена за ночь</label>

                <input type="number"
                       id="pricePerNight"
                       name="pricePerNight"
                       min="0.01"
                       step="0.01"
                       required>
            </div>

            <div class="form-group">
                <label for="capacity">Вместимость</label>

                <input type="number"
                       id="capacity"
                       name="capacity"
                       min="1"
                       required>
            </div>

            <div class="form-group">
                <button type="submit">
                    Добавить номер
                </button>
            </div>

        </form>

    </section>

    <section class="card">

        <h2>Список номеров</h2>

        <c:choose>

            <c:when test="${empty rooms}">
                <p class="empty-message">
                    Номера пока не добавлены.
                </p>
            </c:when>

            <c:otherwise>

                <div class="table-wrapper">

                    <table>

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
                                        <div class="actions">

                                            <form method="post"
                                                  action="${pageContext.request.contextPath}/rooms">

                                                <input type="hidden"
                                                       name="action"
                                                       value="delete">

                                                <input type="hidden"
                                                       name="id"
                                                       value="${room.id}">

                                                <button type="submit"
                                                        class="btn-danger"
                                                        onclick="return confirm('Удалить номер?')">
                                                    Удалить
                                                </button>

                                            </form>

                                        </div>
                                    </td>
                                </tr>

                            </c:forEach>

                        </tbody>

                    </table>

                </div>

            </c:otherwise>

        </c:choose>

    </section>

</main>

<%@ include file="../fragments/footer.jspf" %>

</body>
</html>
