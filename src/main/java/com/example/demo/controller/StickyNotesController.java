package com.example.demo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class StickyNotesController {

    @GetMapping("/")
    public String index() {
        return "sticky-notes";
    }

    @GetMapping("/notes")
    public String notes() {
        return "sticky-notes";
    }

    @GetMapping("/sticky-notes")
    public String stickyNotes() {
        return "sticky-notes";
    }
}

