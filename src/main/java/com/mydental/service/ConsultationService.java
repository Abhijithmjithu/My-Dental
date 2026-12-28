package com.mydental.service;

import java.math.BigDecimal;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.mydental.entity.Appointment;
import com.mydental.entity.Consultation;
import com.mydental.entity.Doctor;
import com.mydental.entity.Patient;
import com.mydental.repository.AppointmentRepository;
import com.mydental.repository.ConsultationRepository;
import com.mydental.repository.DoctorRepository;
import com.mydental.repository.PatientRepository;

@Service
public class ConsultationService {

	@Autowired
	private ConsultationRepository consultationRepository;

	@Autowired
	private AppointmentRepository appointmentRepository;

	@Autowired
	private DoctorRepository doctorRepository;

	@Autowired
	private PatientRepository patientRepository;

	// Add a new consultation
	public void create(Consultation consultation, Integer appointmentId, Integer patientId, Integer doctorId) {

		Optional<Doctor> doctorResult = doctorRepository.findById(doctorId);
		Optional<Patient> patientResult = patientRepository.findById(patientId);

		if (doctorResult.isEmpty() || patientResult.isEmpty()) {
			throw new IllegalArgumentException("Doctor or patient not found");
		}

		consultation.setDoctor(doctorResult.get());
		consultation.setPatient(patientResult.get());

		if (appointmentId != null) {

			Optional<Appointment> appointmentResult = appointmentRepository.findById(appointmentId);

			if (appointmentResult.isEmpty()) {
				throw new IllegalArgumentException("Appointment not found");
			}

			Appointment appointment = appointmentResult.get();

			if (!appointment.getDoctor().getDoctorId().equals(doctorId)
					|| !appointment.getPatient().getPatientId().equals(patientId)) {
				throw new IllegalArgumentException("Appointment does not match this doctor and patient");
			}

			if (consultationRepository.existsByAppointment(appointment)) {
				throw new IllegalArgumentException("This appointment already has a consultation");
			}

			consultation.setAppointment(appointment);
		}

		if (consultation.getTreatmentPrice() == null) {
			consultation.setTreatmentPrice(BigDecimal.ZERO);
		}

		consultationRepository.save(consultation);
	}

	// Edit an existing consultation
	public void update(Consultation form, Integer doctorId) {

		Optional<Consultation> result = consultationRepository.findById(form.getConsultationId());

		if (result.isEmpty()) {
			throw new IllegalArgumentException("Consultation not found");
		}

		Consultation consultation = result.get();

		if (!consultation.getDoctor().getDoctorId().equals(doctorId)) {
			throw new IllegalArgumentException("This is not your consultation");
		}

		consultation.setSymptoms(form.getSymptoms());
		consultation.setDiagnosis(form.getDiagnosis());
		consultation.setNotes(form.getNotes());
		consultation.setTreatmentName(form.getTreatmentName());
		consultation.setTreatmentStatus(form.getTreatmentStatus());

		if (form.getTreatmentPrice() == null) {
			consultation.setTreatmentPrice(BigDecimal.ZERO);
		} else {
			consultation.setTreatmentPrice(form.getTreatmentPrice());
		}

		consultationRepository.save(consultation);
	}
}