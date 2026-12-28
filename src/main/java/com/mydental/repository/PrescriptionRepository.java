// PrescriptionRepository.java
package com.mydental.repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import com.mydental.entity.Doctor;
import com.mydental.entity.Prescription;

public interface PrescriptionRepository extends JpaRepository<Prescription, Integer> {
	// prescription -> consultation -> doctor
	List<Prescription> findByConsultationDoctor(Doctor doctor);
}