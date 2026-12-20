
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Главная страница | Hotel Booking</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<%@ include file="WEB-INF/fragments/header.jspf" %>

<main class="container">

    <h1>Система бронирования отеля</h1>

    <section class="card">

        <h2>Добро пожаловать в Hotel Booking</h2>

        <p>
            Веб-приложение для управления гостиничными
            номерами, гостями и бронированиями.
        </p>

        <p>
            Выберите необходимый раздел для начала работы.
        </p>

    </section>

    <div class="dashboard">

        <section class="dashboard-card">

            <h2>Номера</h2>

            <p>
                Просмотр списка номеров,
                добавление и удаление номеров отеля.
            </p>

            <a class="btn"
               href="${pageContext.request.contextPath}/rooms">

                Управление номерами

            </a>

        </section>

        <section class="dashboard-card">

            <h2>Поиск номеров</h2>

            <p>
                Поиск свободных номеров по датам
                проживания и количеству гостей.
            </p>

            <a class="btn"
               href="${pageContext.request.contextPath}/search">

                Найти номер

            </a>

        </section>

        <section class="dashboard-card">

            <h2>Гости</h2>

            <p>
                Регистрация новых гостей,
                просмотр и удаление записей.
            </p>

            <a class="btn"
               href="${pageContext.request.contextPath}/guests">

                Управление гостями

            </a>

        </section>

        <section class="dashboard-card">

            <h2>Бронирования</h2>

            <p>
                Создание, просмотр, отмена
                и завершение бронирований.
            </p>

            <a class="btn"
               href="${pageContext.request.contextPath}/bookings">

                Управление бронированиями

            </a>

        </section>

    </div>

</main>

<%@ include file="WEB-INF/fragments/footer.jspf" %>

</body>
</html>
