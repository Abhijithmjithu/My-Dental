package com.mydental.repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import com.mydental.entity.Patient;

public interface PatientRepository extends JpaRepository<Patient, Integer> {
	List<Patient> findByPatientNameContainingIgnoreCaseOrPhoneContainingOrEmailContainingIgnoreCase(String patientName,
			String phone, String email);

	List<Patient> findTop5ByOrderByPatientIdDesc();
}