
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Бронирования | Hotel Booking</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<%@ include file="../fragments/header.jspf" %>

<main class="container">

    <h1>Управление бронированиями</h1>

    <c:if test="${not empty error}">
        <div class="alert alert-error">
            <c:out value="${error}"/>
        </div>
    </c:if>

    <section class="card">

        <h2>Новое бронирование</h2>

        <c:choose>

            <c:when test="${empty guests}">

                <p class="empty-message">
                    Для создания бронирования необходимо
                    зарегистрировать гостя.
                </p>

                <a class="btn"
                   href="${pageContext.request.contextPath}/guests">
                    Добавить гостя
                </a>

            </c:when>

            <c:when test="${empty rooms}">

                <p class="empty-message">
                    Для создания бронирования необходимо
                    добавить номер.
                </p>

                <a class="btn"
                   href="${pageContext.request.contextPath}/rooms">
                    Добавить номер
                </a>

            </c:when>

            <c:otherwise>

                <form method="post"
                      action="${pageContext.request.contextPath}/bookings"
                      class="form-grid">

                    <input type="hidden"
                           name="action"
                           value="add">

                    <div class="form-group">

                        <label for="guestId">Гость</label>

                        <select id="guestId"
                                name="guestId"
                                required>

                            <c:forEach var="guest" items="${guests}">

                                <option value="${guest.id}"
                                    ${guest.id.toString() eq selectedGuestId ? 'selected' : ''}>

                                    <c:out value="${guest.name}"/>

                                </option>

                            </c:forEach>

                        </select>

                    </div>

                    <div class="form-group">

                        <label for="roomId">Номер</label>

                        <select id="roomId"
                                name="roomId"
                                required>

                            <c:forEach var="room" items="${rooms}">

                                <option value="${room.id}"
                                    ${room.id.toString() eq selectedRoomId ? 'selected' : ''}>

                                    <c:out value="${room.number}"/>
                                    -
                                    <c:out value="${room.type}"/>

                                </option>

                            </c:forEach>

                        </select>

                    </div>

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

                        <button type="submit"
                                class="btn-success">
                            Забронировать
                        </button>

                    </div>

                </form>

            </c:otherwise>

        </c:choose>

    </section>

    <section class="card">

        <h2>Список бронирований</h2>

        <c:choose>

            <c:when test="${empty bookings}">

                <p class="empty-message">
                    Бронирований пока нет.
                </p>

            </c:when>

            <c:otherwise>

                <div class="table-wrapper">

                    <table>

                        <thead>
                            <tr>
                                <th>Гость</th>
                                <th>Номер</th>
                                <th>Дата заезда</th>
                                <th>Дата выезда</th>
                                <th>Гостей</th>
                                <th>Стоимость</th>
                                <th>Статус</th>
                                <th>Действия</th>
                            </tr>
                        </thead>

                        <tbody>

                            <c:forEach var="booking"
                                       items="${bookings}">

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

                                                <span class="status status-active">
                                                    Активно
                                                </span>

                                            </c:when>

                                            <c:when test="${booking.status == 'CANCELLED'}">

                                                <span class="status status-cancelled">
                                                    Отменено
                                                </span>

                                            </c:when>

                                            <c:when test="${booking.status == 'COMPLETED'}">

                                                <span class="status status-completed">
                                                    Завершено
                                                </span>

                                            </c:when>

                                            <c:otherwise>

                                                <span class="status">
                                                    <c:out value="${booking.status}"/>
                                                </span>

                                            </c:otherwise>

                                        </c:choose>

                                    </td>

                                    <td>

                                        <c:choose>

                                            <c:when test="${booking.status == 'ACTIVE'}">

                                                <form method="post"
                                                      action="${pageContext.request.contextPath}/bookings"
                                                      class="actions">

                                                    <input type="hidden"
                                                           name="id"
                                                           value="${booking.id}">

                                                    <button type="submit"
                                                            name="action"
                                                            value="cancel"
                                                            class="btn-danger"
                                                            onclick="return confirm('Отменить бронирование?')">

                                                        Отменить

                                                    </button>

                                                    <button type="submit"
                                                            name="action"
                                                            value="complete"
                                                            class="btn-success"
                                                            onclick="return confirm('Завершить бронирование?')">

                                                        Завершить

                                                    </button>

                                                </form>

                                            </c:when>

                                            <c:otherwise>
                                                Нет действий
                                            </c:otherwise>

                                        </c:choose>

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
