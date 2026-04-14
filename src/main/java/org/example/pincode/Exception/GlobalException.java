package org.example.pincode.Exception;

import org.apache.logging.log4j.*;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

@ControllerAdvice
public class GlobalException {

	


    @ExceptionHandler(Exception.class)
    public String handleAllExceptions(Exception ex, Model model) {

        model.addAttribute("errorMessage",ex.getMessage());
        return "error";
    }
}