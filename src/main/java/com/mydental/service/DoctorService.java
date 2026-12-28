package com.mydental.service;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.mydental.entity.Doctor;
import com.mydental.entity.User;
import com.mydental.repository.DoctorRepository;
import com.mydental.repository.UserRepository;

@Service
public class DoctorService {

	@Autowired
	private DoctorRepository doctorRepository;

	@Autowired
	private UserRepository userRepository;

	public List<Doctor> getAllDoctors() {
		return doctorRepository.findAll();
	}

	public long getTotalDoctors() {
		return doctorRepository.count();
	}

	@Transactional
	public void save(Doctor doctor, String username, String password) {

		boolean isNew;

		if (doctor.getDoctorId() == null) {
			isNew = true;
		} else {
			isNew = false;
		}

		if (doctor.getEmail() != null && doctor.getEmail().isBlank()) {
			doctor.setEmail(null);
		}

		if (doctor.getConsultationFee() == null) {
			doctor.setConsultationFee(BigDecimal.ZERO);
		}

		if (isNew) {
			if (userRepository.existsByUsername(username.trim())) {
				throw new IllegalArgumentException("Username already exists");
			}
			if (userRepository.existsByEmail(doctor.getEmail())) {
				throw new IllegalArgumentException("Email already exists");
			}
		}

		Doctor savedDoctor = doctorRepository.save(doctor);

		if (isNew) {
			User user = new User();
			user.setDoctor(savedDoctor);
			user.setUsername(username.trim());
			user.setEmail(savedDoctor.getEmail());
			user.setPassword(password);
			user.setRole("DOCTOR");
			userRepository.save(user);
		}
	}

	@Transactional
	public void delete(Integer doctorId) {

		Optional<Doctor> result = doctorRepository.findById(doctorId);

		if (result.isEmpty()) {
			throw new IllegalArgumentException("Doctor not found");
		}

		Doctor doctor = result.get();

		Optional<User> user = userRepository.findByDoctor(doctor);

		if (user.isPresent()) {
			userRepository.delete(user.get());
		}

		doctorRepository.delete(doctor);
	}
}