package org.example;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;
import org.springframework.boot.builder.SpringApplicationBuilder;

/**
 * Main Spring Boot application class for the Hotel Reservation System.
 * This class serves as the entry point for the application.
 */
@SpringBootApplication
public class HotelReservationApplication extends SpringBootServletInitializer {

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder application) {
        return application.sources(HotelReservationApplication.class);
    }

    public static void main(String[] args) {
        SpringApplication.run(HotelReservationApplication.class, args);
    }
}