package org.example.pincode.Controller;

import jakarta.servlet.http.HttpSession;
import org.example.pincode.entity.user;
import org.example.pincode.Repo.userRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class UserController {

    @Autowired
    private userRepo repo;

    // LOGIN PAGE
    @GetMapping("/")
    public String loginPage() {
        return "login";
    }

    // REGISTER PAGE
    @GetMapping("/register")
    public String registerPage() {
        return "register";
    }


    @PostMapping("/register")
    public String saveUser(user users) {

        repo.save(users);
        return "redirect:/";
    }


    @PostMapping("/login")
    public String login(String username,
                        String password,
                        HttpSession session,
                        Model model) {

        user users =
                repo.findByUsernameAndPassword(username, password);

        if(users != null) {


            session.setAttribute("user", users);

            return "redirect:/pincode/list";
        }

        model.addAttribute("error","Invalid credentials");
        return "login";
    }


    @GetMapping("/logout")
    public String logout(HttpSession session) {

        session.invalidate();
        return "redirect:/";
    }
}