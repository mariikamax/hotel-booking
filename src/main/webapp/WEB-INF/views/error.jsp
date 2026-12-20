
<%@ page contentType="text/html;charset=UTF-8"
         language="java"
         isErrorPage="true" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Ошибка | Hotel Booking</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<%@ include file="../fragments/header.jspf" %>

<main class="container">

    <section class="card">

        <c:set var="statusCode"
               value="${requestScope['jakarta.servlet.error.status_code']}"/>

        <h1>
            Ошибка <c:out value="${statusCode}"/>
        </h1>

        <div class="alert alert-error">

            <c:choose>

                <c:when test="${statusCode == 400}">
                    Некорректный запрос.
                    Проверьте введённые данные.
                </c:when>

                <c:when test="${statusCode == 404}">
                    Запрашиваемая страница не найдена.
                </c:when>

                <c:when test="${statusCode == 405}">
                    Данный метод запроса не поддерживается.
                </c:when>

                <c:when test="${statusCode == 500}">
                    Произошла внутренняя ошибка сервера.
                    Попробуйте повторить действие позже.
                </c:when>

                <c:otherwise>
                    При выполнении запроса произошла ошибка.
                </c:otherwise>

            </c:choose>

        </div>

        <p>
            Вернитесь на главную страницу
            или выберите необходимый раздел в меню.
        </p>

        <a class="btn"
           href="${pageContext.request.contextPath}/">
            Вернуться на главную
        </a>

    </section>

</main>

<%@ include file="../fragments/footer.jspf" %>

</body>
</html>
