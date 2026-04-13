package com.restaurant.ex5.exception;

import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.ui.Model;

@ControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(IllegalStateException.class)
    public String handleIllegalStateException(IllegalStateException ex, Model model) {
        // Check if the exception message contains "exceeds maximum size"
        if (ex.getMessage() != null && ex.getMessage().contains("exceeds maximum size")) {
            model.addAttribute("errorMessage", "File quá large - Vui lòng upload file không quá 10MB");
            model.addAttribute("errorType", "FILE_SIZE_EXCEEDED");
        } else {
            model.addAttribute("errorMessage", "Lão system error: " + ex.getMessage());
            model.addAttribute("errorType", "SYSTEM_ERROR");
        }
        
        return "error";
    }

    @ExceptionHandler(Exception.class)
    public String handleGenericException(Exception ex, Model model) {
        model.addAttribute("errorMessage", "Lão system error: " + ex.getMessage());
        model.addAttribute("errorType", "GENERIC_ERROR");
        return "error";
    }
}
