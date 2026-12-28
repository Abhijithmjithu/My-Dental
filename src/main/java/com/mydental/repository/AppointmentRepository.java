// AppointmentRepository.java
package com.mydental.repository;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import com.mydental.entity.Appointment;
import com.mydental.entity.Doctor;

public interface AppointmentRepository extends JpaRepository<Appointment, Integer> {
	List<Appointment> findByDoctor(Doctor doctor);

	List<Appointment> findByAppointmentDate(LocalDate date);

	boolean existsByDoctorAndAppointmentDateAndAppointmentTimeAndStatusNotAndAppointmentIdNot(Doctor doctor,
			LocalDate date, LocalTime time, String status, Integer appointmentId);
}