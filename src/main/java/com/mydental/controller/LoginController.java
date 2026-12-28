package com.mydental.controller;

import java.util.Optional;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.mydental.entity.User;
import com.mydental.service.AuthService;

@Controller
public class LoginController {

	@Autowired
	private AuthService authService;

	@GetMapping({ "/", "/login" })
	public ModelAndView showLogin() {
		return new ModelAndView("login");
	}

	@PostMapping("/login")
	public ModelAndView login(@RequestParam String username, @RequestParam String password,
			HttpServletRequest request) {

		Optional<User> result = authService.authenticate(username, password);

		if (result.isEmpty()) {
			ModelAndView mv = new ModelAndView("login");
			mv.addObject("error", "Invalid username or password");
			return mv;
		}

		User user = result.get();

		HttpSession session = request.getSession();
		request.changeSessionId();
		session.setAttribute("role", user.getRole());

		if ("DOCTOR".equals(user.getRole())) {
			session.setAttribute("doctorId", user.getDoctor().getDoctorId());
			session.setAttribute("displayName", user.getDoctor().getDoctorName());
			return new ModelAndView("redirect:/doctor/dashboard");
		}

		session.setAttribute("displayName", user.getUsername());
		return new ModelAndView("redirect:/admin/dashboard");
	}

	@GetMapping("/logout")
	public ModelAndView logout(HttpSession session) {
		session.invalidate();
		return new ModelAndView("redirect:/login");
	}
}