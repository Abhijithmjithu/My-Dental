// ConsultationRepository.java
package com.mydental.repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import com.mydental.entity.Appointment;
import com.mydental.entity.Consultation;
import com.mydental.entity.Doctor;

public interface ConsultationRepository extends JpaRepository<Consultation, Integer> {
	List<Consultation> findByDoctor(Doctor doctor);

	boolean existsByAppointment(Appointment appointment);
}