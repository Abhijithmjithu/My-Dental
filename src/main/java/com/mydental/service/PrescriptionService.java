package com.mydental.service;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.mydental.entity.Consultation;
import com.mydental.entity.Prescription;
import com.mydental.repository.ConsultationRepository;
import com.mydental.repository.PrescriptionRepository;

@Service
public class PrescriptionService {

	@Autowired
	private PrescriptionRepository prescriptionRepository;

	@Autowired
	private ConsultationRepository consultationRepository;

	public void create(Prescription prescription, Integer consultationId, Integer doctorId) {

		Optional<Consultation> result = consultationRepository.findById(consultationId);

		if (result.isEmpty()) {
			throw new IllegalArgumentException("Consultation not found");
		}

		Consultation consultation = result.get();

		if (!consultation.getDoctor().getDoctorId().equals(doctorId)) {
			throw new IllegalArgumentException("This is not your consultation");
		}

		prescription.setConsultation(consultation);
		prescriptionRepository.save(prescription);
	}
}