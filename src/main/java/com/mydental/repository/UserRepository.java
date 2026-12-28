// UserRepository.java
package com.mydental.repository;

import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import com.mydental.entity.Doctor;
import com.mydental.entity.User;

public interface UserRepository extends JpaRepository<User, Integer> {
	Optional<User> findByUsername(String username);

	Optional<User> findByDoctor(Doctor doctor);

	boolean existsByUsername(String username);

	boolean existsByEmail(String email);
}