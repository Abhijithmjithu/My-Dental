package com.mydental.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.mydental.entity.Patient;
import com.mydental.repository.PatientRepository;

@Service
public class PatientService {

	@Autowired
	private PatientRepository patientRepository;

	public Patient savePatient(Patient patient) {
		return patientRepository.save(patient);
	}

	public List<Patient> getAllPatients() {
		return patientRepository.findAll();
	}

	public Optional<Patient> getPatientById(Integer id) {
		return patientRepository.findById(id);
	}

	public List<Patient> searchPatients(String keyword) {

		if (keyword == null || keyword.trim().isEmpty()) {
			return patientRepository.findAll();
		}

		return patientRepository.findByPatientNameContainingIgnoreCaseOrPhoneContainingOrEmailContainingIgnoreCase(
				keyword, keyword, keyword);
	}

	public long getTotalPatients() {
		return patientRepository.count();
	}

	public Patient updatePatient(Patient patient) {
		return patientRepository.save(patient);
	}

	public void deletePatient(Integer id) {
		patientRepository.deleteById(id);
	}
}