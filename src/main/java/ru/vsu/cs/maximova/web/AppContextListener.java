package ru.vsu.cs.maximova.web;

import com.zaxxer.hikari.HikariDataSource;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

import ru.vsu.cs.maximova.config.DatabaseConfig;
import ru.vsu.cs.maximova.config.DatabaseMigration;
import ru.vsu.cs.maximova.repository.jdbc.JdbcBookingRepository;
import ru.vsu.cs.maximova.repository.jdbc.JdbcGuestRepository;
import ru.vsu.cs.maximova.repository.jdbc.JdbcRoomRepository;
import ru.vsu.cs.maximova.service.impl.BookingServiceImpl;
import ru.vsu.cs.maximova.service.impl.GuestServiceImpl;
import ru.vsu.cs.maximova.service.impl.RoomServiceImpl;

import javax.sql.DataSource;

@WebListener
public class AppContextListener implements ServletContextListener {

    private DataSource dataSource;

    @Override
    public void contextInitialized(ServletContextEvent event) {
        dataSource = DatabaseConfig.createDataSource();

        DatabaseMigration.migrate(dataSource);

        JdbcRoomRepository roomRepository =
                new JdbcRoomRepository(dataSource);

        JdbcGuestRepository guestRepository =
                new JdbcGuestRepository(dataSource);

        JdbcBookingRepository bookingRepository =
                new JdbcBookingRepository(
                        dataSource,
                        guestRepository,
                        roomRepository
                );

        ServletContext context = event.getServletContext();

        context.setAttribute(
                "roomService",
                new RoomServiceImpl(roomRepository)
        );

        context.setAttribute(
                "guestService",
                new GuestServiceImpl(guestRepository)
        );

        context.setAttribute(
                "bookingService",
                new BookingServiceImpl(
                        bookingRepository,
                        guestRepository,
                        roomRepository
                )
        );
    }

    @Override
    public void contextDestroyed(ServletContextEvent event) {
        if (dataSource instanceof HikariDataSource) {
            ((HikariDataSource) dataSource).close();
        }
    }
}
