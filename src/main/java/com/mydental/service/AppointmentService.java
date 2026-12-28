package com.mydental.service;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.mydental.entity.Appointment;
import com.mydental.entity.Doctor;
import com.mydental.entity.Patient;
import com.mydental.repository.AppointmentRepository;
import com.mydental.repository.DoctorRepository;
import com.mydental.repository.PatientRepository;

@Service
public class AppointmentService {

	@Autowired
	private AppointmentRepository appointmentRepository;

	@Autowired
	private DoctorRepository doctorRepository;

	@Autowired
	private PatientRepository patientRepository;

	public void save(Integer id, Integer patientId, Integer doctorId, LocalDate date, LocalTime time, String type,
			String status, String reason) {

		Optional<Doctor> doctorResult = doctorRepository.findById(doctorId);
		Optional<Patient> patientResult = patientRepository.findById(patientId);

		if (doctorResult.isEmpty() || patientResult.isEmpty()) {
			throw new IllegalArgumentException("Doctor or patient not found");
		}

		Doctor doctor = doctorResult.get();
		Patient patient = patientResult.get();

		Integer currentId = 0;
		if (id != null) {
			currentId = id;
		}

		boolean taken = appointmentRepository
				.existsByDoctorAndAppointmentDateAndAppointmentTimeAndStatusNotAndAppointmentIdNot(doctor, date, time,
						"CANCELLED", currentId);

		if (taken && !"CANCELLED".equals(status)) {
			throw new IllegalArgumentException("The doctor already has an appointment at this time");
		}

		Appointment appointment = new Appointment();

		if (id != null) {
			appointment = getAppointment(id);
		}

		appointment.setPatient(patient);
		appointment.setDoctor(doctor);
		appointment.setAppointmentDate(date);
		appointment.setAppointmentTime(time);
		appointment.setAppointmentType(type);
		appointment.setStatus(status);
		appointment.setReason(reason);

		appointmentRepository.save(appointment);
	}

	public void updateStatus(Integer id, String status, Integer doctorId) {

		Appointment appointment = getAppointment(id);

		if (!appointment.getDoctor().getDoctorId().equals(doctorId)) {
			throw new IllegalArgumentException("This is not your appointment");
		}

		appointment.setStatus(status);
		appointmentRepository.save(appointment);
	}

	public void delete(Integer id) {
		appointmentRepository.deleteById(id);
	}

	private Appointment getAppointment(Integer id) {

		Optional<Appointment> result = appointmentRepository.findById(id);

		if (result.isEmpty()) {
			throw new IllegalArgumentException("Appointment not found");
		}

		return result.get();
	}
}