package com.mydental.controller;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.SessionAttribute;
import org.springframework.web.servlet.ModelAndView;

import com.mydental.entity.Appointment;
import com.mydental.entity.Consultation;
import com.mydental.entity.Doctor;
import com.mydental.entity.Prescription;
import com.mydental.repository.AppointmentRepository;
import com.mydental.repository.ConsultationRepository;
import com.mydental.repository.DoctorRepository;
import com.mydental.repository.PrescriptionRepository;
import com.mydental.service.AppointmentService;
import com.mydental.service.ConsultationService;
import com.mydental.service.PatientService;
import com.mydental.service.PrescriptionService;

@Controller
@RequestMapping("/doctor")
public class DoctorController {

	@Autowired
	private AppointmentService appointmentService;

	@Autowired
	private ConsultationService consultationService;

	@Autowired
	private PrescriptionService prescriptionService;

	@Autowired
	private PatientService patientService;

	@Autowired
	private DoctorRepository doctorRepository;

	@Autowired
	private AppointmentRepository appointmentRepository;

	@Autowired
	private ConsultationRepository consultationRepository;

	@Autowired
	private PrescriptionRepository prescriptionRepository;

	// ---------- Dashboard ----------

	@GetMapping("/dashboard")
	public ModelAndView dashboard(@SessionAttribute Integer doctorId) {

		Doctor doctor = currentDoctor(doctorId);
		LocalDate today = LocalDate.now();
		List<Appointment> all = appointmentRepository.findByDoctor(doctor);

		List<Appointment> todayAppointments = new ArrayList<>();
		Set<Integer> patientIds = new HashSet<>();
		for (Appointment a : all) {
			patientIds.add(a.getPatient().getPatientId());
			if (a.getAppointmentDate().equals(today)) {
				todayAppointments.add(a);
			}
		}

		int completed = 0;
		for (Consultation c : consultationRepository.findByDoctor(doctor)) {
			if ("COMPLETED".equals(c.getTreatmentStatus())) {
				completed++;
			}
		}

		ModelAndView mv = new ModelAndView("doctor/dashboard");
		mv.addObject("doctor", doctor);
		mv.addObject("todayDate", today);
		mv.addObject("todayAppointments", todayAppointments);
		mv.addObject("todayAppointmentsCount", todayAppointments.size());
		mv.addObject("totalPatients", patientIds.size());
		mv.addObject("completedConsultationsCount", completed);
		mv.addObject("pendingAppointmentsCount", countAppointments(all, "BOOKED"));
		return mv;
	}

	// ---------- Appointments ----------

	@GetMapping("/appointments")
	public ModelAndView appointments(@SessionAttribute Integer doctorId) {
		List<Appointment> list = appointmentRepository.findByDoctor(currentDoctor(doctorId));

		ModelAndView mv = new ModelAndView("doctor/appointments");
		mv.addObject("appointments", list);
		mv.addObject("totalAppointments", list.size());
		mv.addObject("bookedAppointments", countAppointments(list, "BOOKED"));
		mv.addObject("completedAppointments", countAppointments(list, "COMPLETED"));
		mv.addObject("cancelledAppointments", countAppointments(list, "CANCELLED"));
		return mv;
	}

	@PostMapping("/appointments/status")
	public ModelAndView updateStatus(@SessionAttribute Integer doctorId, @RequestParam Integer appointmentId,
			@RequestParam String status, HttpSession session) {
		try {
			appointmentService.updateStatus(appointmentId, status, doctorId);
			session.setAttribute("successMessage", "Status updated");
		} catch (IllegalArgumentException e) {
			session.setAttribute("errorMessage", e.getMessage());
		}
		return new ModelAndView("redirect:/doctor/appointments");
	}

	// ---------- Consultations ----------

	@GetMapping("/consultations")
	public ModelAndView consultations(@SessionAttribute Integer doctorId) {

		Doctor doctor = currentDoctor(doctorId);
		List<Consultation> list = consultationRepository.findByDoctor(doctor);

		// Appointments that can still get a consultation
		List<Appointment> available = new ArrayList<>();
		for (Appointment a : appointmentRepository.findByDoctor(doctor)) {
			boolean open = "BOOKED".equals(a.getStatus()) || "COMPLETED".equals(a.getStatus());
			if (open && !consultationRepository.existsByAppointment(a)) {
				available.add(a);
			}
		}

		int completed = 0;
		int planned = 0;
		for (Consultation c : list) {
			if ("COMPLETED".equals(c.getTreatmentStatus())) {
				completed++;
			} else if ("PLANNED".equals(c.getTreatmentStatus())) {
				planned++;
			}
		}

		ModelAndView mv = new ModelAndView("doctor/consultations");
		mv.addObject("consultations", list);
		mv.addObject("availableAppointments", available);
		mv.addObject("patients", patientService.getAllPatients());
		mv.addObject("totalConsultations", list.size());
		mv.addObject("completedConsultations", completed);
		mv.addObject("plannedConsultations", planned);
		return mv;
	}

	@PostMapping("/consultations/save")
	public ModelAndView saveConsultation(@SessionAttribute Integer doctorId, @ModelAttribute Consultation consultation,
			@RequestParam(required = false) Integer appointmentId, @RequestParam Integer patientId,
			HttpSession session) {
		try {
			consultationService.create(consultation, appointmentId, patientId, doctorId);
			session.setAttribute("successMessage", "Consultation saved");
		} catch (IllegalArgumentException e) {
			session.setAttribute("errorMessage", e.getMessage());
		}
		return new ModelAndView("redirect:/doctor/consultations");
	}

	@PostMapping("/consultations/update")
	public ModelAndView updateConsultation(@SessionAttribute Integer doctorId,
			@ModelAttribute Consultation consultation, HttpSession session) {
		try {
			consultationService.update(consultation, doctorId);
			session.setAttribute("successMessage", "Consultation updated");
		} catch (IllegalArgumentException e) {
			session.setAttribute("errorMessage", e.getMessage());
		}
		return new ModelAndView("redirect:/doctor/consultations");
	}

	// ---------- Prescriptions ----------

	@GetMapping("/prescriptions")
	public ModelAndView prescriptions(@SessionAttribute Integer doctorId) {

		Doctor doctor = currentDoctor(doctorId);
		List<Prescription> list = prescriptionRepository.findByConsultationDoctor(doctor);

		Set<Integer> patientIds = new HashSet<>();
		Set<String> medicines = new HashSet<>();
		for (Prescription p : list) {
			patientIds.add(p.getConsultation().getPatient().getPatientId());
			medicines.add(p.getMedicineName().toLowerCase());
		}

		ModelAndView mv = new ModelAndView("doctor/prescriptions");
		mv.addObject("prescriptions", list);
		mv.addObject("availableConsultations", consultationRepository.findByDoctor(doctor));
		mv.addObject("totalPrescriptions", list.size());
		mv.addObject("patientsPrescribed", patientIds.size());
		mv.addObject("differentMedicines", medicines.size());
		return mv;
	}

	@PostMapping("/prescriptions/save")
	public ModelAndView savePrescription(@SessionAttribute Integer doctorId, @ModelAttribute Prescription prescription,
			@RequestParam Integer consultationId, HttpSession session) {
		try {
			prescriptionService.create(prescription, consultationId, doctorId);
			session.setAttribute("successMessage", "Prescription saved");
		} catch (IllegalArgumentException e) {
			session.setAttribute("errorMessage", e.getMessage());
		}
		return new ModelAndView("redirect:/doctor/prescriptions");
	}

	// ---------- Helper methods ----------

	private Doctor currentDoctor(Integer doctorId) {
		return doctorRepository.findById(doctorId).orElseThrow();
	}

	private int countAppointments(List<Appointment> list, String status) {
		int count = 0;
		for (Appointment a : list) {
			if (status.equals(a.getStatus())) {
				count++;
			}
		}
		return count;
	}
}