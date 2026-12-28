package com.mydental.service;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.mydental.entity.User;
import com.mydental.repository.UserRepository;

@Service
public class AuthService {

	@Autowired
	private UserRepository userRepository;

	public Optional<User> authenticate(String username, String password) {

		Optional<User> result = userRepository.findByUsername(username.trim());

		if (result.isEmpty()) {
			return Optional.empty();
		}

		User user = result.get();

		if (!user.getPassword().equals(password)) {
			return Optional.empty();
		}

		return result;
	}
}