
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Поиск свободных номеров | Hotel Booking</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<%@ include file="../fragments/header.jspf" %>

<main class="container">

    <h1>Поиск свободных номеров</h1>

    <c:if test="${not empty error}">
        <div class="alert alert-error">
            <c:out value="${error}"/>
        </div>
    </c:if>

    <section class="card">

        <h2>Параметры поиска</h2>

        <form method="get"
              action="${pageContext.request.contextPath}/search"
              class="form-grid">

            <div class="form-group">

                <label for="checkIn">Дата заезда</label>

                <input type="date"
                       id="checkIn"
                       name="checkIn"
                       min="${today}"
                       value="<c:out value='${checkIn}'/>"
                       required>

            </div>

            <div class="form-group">

                <label for="checkOut">Дата выезда</label>

                <input type="date"
                       id="checkOut"
                       name="checkOut"
                       min="${today}"
                       value="<c:out value='${checkOut}'/>"
                       required>

            </div>

            <div class="form-group">

                <label for="guestsCount">
                    Количество гостей
                </label>

                <input type="number"
                       id="guestsCount"
                       name="guestsCount"
                       min="1"
                       value="<c:out value='${guestsCount}'/>"
                       required>

            </div>

            <div class="form-group">

                <button type="submit">
                    Найти номера
                </button>

            </div>

        </form>

    </section>

    <c:if test="${searched and empty error}">

        <section class="card">

            <h2>Результаты поиска</h2>

            <c:choose>

                <c:when test="${empty rooms}">

                    <p class="empty-message">
                        Свободных номеров на выбранные даты нет.
                        Попробуйте изменить параметры поиска.
                    </p>

                </c:when>

                <c:otherwise>

                    <div class="alert alert-success">
                        Найдены свободные номера.
                        Выберите подходящий номер для бронирования.
                    </div>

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

                                            <c:url var="bookingUrl"
                                                   value="/bookings">

                                                <c:param name="roomId"
                                                         value="${room.id}"/>

                                                <c:param name="checkIn"
                                                         value="${checkIn}"/>

                                                <c:param name="checkOut"
                                                         value="${checkOut}"/>

                                                <c:param name="guestsCount"
                                                         value="${guestsCount}"/>

                                            </c:url>

                                            <a class="btn btn-success"
                                               href="${bookingUrl}">

                                                Забронировать

                                            </a>

                                        </td>

                                    </tr>

                                </c:forEach>

                            </tbody>

                        </table>

                    </div>

                </c:otherwise>

            </c:choose>

        </section>

    </c:if>

</main>

<%@ include file="../fragments/footer.jspf" %>

</body>
</html>
