
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Управление гостями | Hotel Booking</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<%@ include file="../fragments/header.jspf" %>

<main class="container">

    <h1>Управление гостями</h1>

    <c:if test="${not empty error}">
        <div class="alert alert-error">
            <c:out value="${error}"/>
        </div>
    </c:if>

    <section class="card">

        <h2>Регистрация гостя</h2>

        <form method="post"
              action="${pageContext.request.contextPath}/guests"
              class="form-grid">

            <input type="hidden" name="action" value="add">

            <div class="form-group">

                <label for="name">Имя гостя</label>

                <input type="text"
                       id="name"
                       name="name"
                       placeholder="Введите имя"
                       required>

            </div>

            <div class="form-group">

                <label for="email">Электронная почта</label>

                <input type="email"
                       id="email"
                       name="email"
                       placeholder="example@mail.ru"
                       required>

            </div>

            <div class="form-group">

                <label for="phone">Телефон</label>

                <input type="tel"
                       id="phone"
                       name="phone"
                       placeholder="+7 (900) 000-00-00"
                       required>

            </div>

            <div class="form-group">

                <button type="submit">
                    Добавить гостя
                </button>

            </div>

        </form>

    </section>

    <section class="card">

        <h2>Список гостей</h2>

        <c:choose>

            <c:when test="${empty guests}">

                <p class="empty-message">
                    Гости пока не зарегистрированы.
                </p>

            </c:when>

            <c:otherwise>

                <div class="table-wrapper">

                    <table>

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

                                        <div class="actions">

                                            <form method="post"
                                                  action="${pageContext.request.contextPath}/guests">

                                                <input type="hidden"
                                                       name="action"
                                                       value="delete">

                                                <input type="hidden"
                                                       name="id"
                                                       value="${guest.id}">

                                                <button type="submit"
                                                        class="btn-danger"
                                                        onclick="return confirm('Удалить гостя?')">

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
