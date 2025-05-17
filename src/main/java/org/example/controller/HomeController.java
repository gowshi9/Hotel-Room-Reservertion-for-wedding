package org.example.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

/**
 * Controller for the home page and general navigation.
 */
@Controller
public class HomeController {

    /**
     * Display the home page.
     *
     * @return the view name
     */
    @GetMapping("/")
    public String home() {
        return "home";
    }
}