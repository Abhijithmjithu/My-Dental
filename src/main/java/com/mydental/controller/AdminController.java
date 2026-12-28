package com.mydental.controller;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.mydental.entity.Appointment;
import com.mydental.entity.Bill;
import com.mydental.entity.Consultation;
import com.mydental.entity.Doctor;
import com.mydental.entity.Patient;
import com.mydental.entity.Payment;
import com.mydental.entity.Prescription;
import com.mydental.repository.AppointmentRepository;
import com.mydental.repository.ConsultationRepository;
import com.mydental.repository.PatientRepository;
import com.mydental.repository.PaymentRepository;
import com.mydental.repository.PrescriptionRepository;
import com.mydental.service.AppointmentService;
import com.mydental.service.BillService;
import com.mydental.service.DoctorService;
import com.mydental.service.PatientService;

@Controller
@RequestMapping("/admin")
public class AdminController {

	@Autowired
	private DoctorService doctorService;

	@Autowired
	private PatientService patientService;

	@Autowired
	private AppointmentService appointmentService;

	@Autowired
	private BillService billService;

	@Autowired
	private PatientRepository patientRepository;

	@Autowired
	private AppointmentRepository appointmentRepository;

	@Autowired
	private ConsultationRepository consultationRepository;

	@Autowired
	private PrescriptionRepository prescriptionRepository;

	@Autowired
	private PaymentRepository paymentRepository;

	// ---------- Dashboard ----------

	@GetMapping("/dashboard")
	public ModelAndView dashboard() {

		LocalDate today = LocalDate.now();
		List<Appointment> todayAppointments = appointmentRepository.findByAppointmentDate(today);

		BigDecimal todayCollection = BigDecimal.ZERO;
		for (Payment payment : paymentRepository.findAll()) {
			if (payment.getPaymentDate().toLocalDate().equals(today)) {
				todayCollection = todayCollection.add(payment.getAmount());
			}
		}

		ModelAndView mv = new ModelAndView("admin/dashboard");
		mv.addObject("totalDoctors", doctorService.getTotalDoctors());
		mv.addObject("totalPatients", patientService.getTotalPatients());
		mv.addObject("todayAppointments", todayAppointments);
		mv.addObject("todayAppointmentsCount", todayAppointments.size());
		mv.addObject("todayCollection", todayCollection);
		mv.addObject("recentPatients", patientRepository.findTop5ByOrderByPatientIdDesc());
		return mv;
	}

	// ---------- Doctors ----------

	@GetMapping("/doctors")
	public ModelAndView doctors() {
		ModelAndView mv = new ModelAndView("admin/doctors");
		mv.addObject("doctors", doctorService.getAllDoctors());
		mv.addObject("totalDoctors", doctorService.getTotalDoctors());
		return mv;
	}

	@PostMapping("/doctors/save")
	public ModelAndView saveDoctor(@ModelAttribute Doctor doctor, @RequestParam(required = false) String username,
			@RequestParam(required = false) String password, HttpSession session) {
		try {
			doctorService.save(doctor, username, password);
			session.setAttribute("successMessage", "Doctor saved");
		} catch (IllegalArgumentException e) {
			session.setAttribute("errorMessage", e.getMessage());
		} catch (DataIntegrityViolationException e) {
			session.setAttribute("errorMessage", "Email is already used or a value is invalid");
		}
		return new ModelAndView("redirect:/admin/doctors");
	}

	@PostMapping("/doctors/delete")
	public ModelAndView deleteDoctor(@RequestParam Integer doctorId, HttpSession session) {
		try {
			doctorService.delete(doctorId);
			session.setAttribute("successMessage", "Doctor deleted");
		} catch (DataIntegrityViolationException e) {
			session.setAttribute("errorMessage", "This doctor has records and cannot be deleted");
		}
		return new ModelAndView("redirect:/admin/doctors");
	}

	// ---------- Patients ----------

	@GetMapping("/patients")
	public ModelAndView patients() {
		ModelAndView mv = new ModelAndView("admin/patients");
		mv.addObject("patients", patientService.getAllPatients());
		mv.addObject("totalPatients", patientService.getTotalPatients());
		return mv;
	}

	@PostMapping("/patients/save")
	public ModelAndView savePatient(@ModelAttribute Patient patient, HttpSession session) {

		// The database does not accept an empty gender
		if (patient.getGender() != null && patient.getGender().isEmpty()) {
			patient.setGender(null);
		}

		patientService.savePatient(patient);
		session.setAttribute("successMessage", "Patient saved");
		return new ModelAndView("redirect:/admin/patients");
	}

	@PostMapping("/patients/delete")
	public ModelAndView deletePatient(@RequestParam Integer patientId, HttpSession session) {
		try {
			patientService.deletePatient(patientId);
			session.setAttribute("successMessage", "Patient deleted");
		} catch (DataIntegrityViolationException e) {
			session.setAttribute("errorMessage", "This patient has records and cannot be deleted");
		}
		return new ModelAndView("redirect:/admin/patients");
	}

	// ---------- Appointments ----------

	@GetMapping("/appointments")
	public ModelAndView appointments() {
		List<Appointment> list = appointmentRepository.findAll();

		ModelAndView mv = new ModelAndView("admin/appointments");
		mv.addObject("appointments", list);
		mv.addObject("patients", patientService.getAllPatients());
		mv.addObject("doctors", doctorService.getAllDoctors());
		mv.addObject("totalAppointments", list.size());
		mv.addObject("bookedAppointments", countAppointments(list, "BOOKED"));
		mv.addObject("completedAppointments", countAppointments(list, "COMPLETED"));
		mv.addObject("cancelledAppointments", countAppointments(list, "CANCELLED"));
		return mv;
	}

	@PostMapping("/appointments/save")
	public ModelAndView saveAppointment(@RequestParam(required = false) Integer appointmentId,
			@RequestParam Integer patientId, @RequestParam Integer doctorId, @RequestParam LocalDate appointmentDate,
			@RequestParam LocalTime appointmentTime, @RequestParam String appointmentType, @RequestParam String status,
			@RequestParam(required = false) String reason, HttpSession session) {
		try {
			appointmentService.save(appointmentId, patientId, doctorId, appointmentDate, appointmentTime,
					appointmentType, status, reason);
			session.setAttribute("successMessage", "Appointment saved");
		} catch (IllegalArgumentException e) {
			session.setAttribute("errorMessage", e.getMessage());
		}
		return new ModelAndView("redirect:/admin/appointments");
	}

	@PostMapping("/appointments/delete")
	public ModelAndView deleteAppointment(@RequestParam Integer appointmentId, HttpSession session) {
		try {
			appointmentService.delete(appointmentId);
			session.setAttribute("successMessage", "Appointment deleted");
		} catch (DataIntegrityViolationException e) {
			session.setAttribute("errorMessage", "This appointment has a consultation");
		}
		return new ModelAndView("redirect:/admin/appointments");
	}

	// ---------- Consultations ----------

	@GetMapping("/consultations")
	public ModelAndView consultations() {
		List<Consultation> list = consultationRepository.findAll();

		int completed = 0;
		int planned = 0;
		for (Consultation c : list) {
			if ("COMPLETED".equals(c.getTreatmentStatus())) {
				completed++;
			} else if ("PLANNED".equals(c.getTreatmentStatus())) {
				planned++;
			}
		}

		ModelAndView mv = new ModelAndView("admin/consultations");
		mv.addObject("consultations", list);
		mv.addObject("totalConsultations", list.size());
		mv.addObject("completedConsultations", completed);
		mv.addObject("plannedConsultations", planned);
		return mv;
	}

	// ---------- Prescriptions ----------

	@GetMapping("/prescriptions")
	public ModelAndView prescriptions() {
		List<Prescription> list = prescriptionRepository.findAll();

		// A Set keeps each value only once
		Set<String> medicines = new HashSet<>();
		Set<Integer> doctorIds = new HashSet<>();
		for (Prescription p : list) {
			medicines.add(p.getMedicineName().toLowerCase());
			doctorIds.add(p.getConsultation().getDoctor().getDoctorId());
		}

		ModelAndView mv = new ModelAndView("admin/prescriptions");
		mv.addObject("prescriptions", list);
		mv.addObject("doctors", doctorService.getAllDoctors());
		mv.addObject("totalPrescriptions", list.size());
		mv.addObject("totalMedicines", medicines.size());
		mv.addObject("prescribingDoctors", doctorIds.size());
		return mv;
	}

	// ---------- Bills ----------

	@GetMapping("/bills")
	public ModelAndView bills() {
		List<Map<String, Object>> rows = billService.billRows();

		int paid = 0;
		int partial = 0;
		int unpaid = 0;
		for (Map<String, Object> row : rows) {
			Bill bill = (Bill) row.get("bill");
			if ("PAID".equals(bill.getStatus())) {
				paid++;
			} else if ("PARTIAL".equals(bill.getStatus())) {
				partial++;
			} else {
				unpaid++;
			}
		}

		ModelAndView mv = new ModelAndView("admin/bills");
		mv.addObject("billRows", rows);
		mv.addObject("patients", patientService.getAllPatients());
		mv.addObject("consultations", consultationRepository.findAll());
		mv.addObject("totalBills", rows.size());
		mv.addObject("paidBills", paid);
		mv.addObject("partialBills", partial);
		mv.addObject("unpaidBills", unpaid);
		return mv;
	}

	@PostMapping("/bills/save")
	public ModelAndView saveBill(@ModelAttribute Bill bill, @RequestParam Integer patientId,
			@RequestParam(required = false) Integer consultationId, HttpSession session) {
		try {
			billService.createBill(bill, patientId, consultationId);
			session.setAttribute("successMessage", "Bill created");
		} catch (IllegalArgumentException e) {
			session.setAttribute("errorMessage", e.getMessage());
		}
		return new ModelAndView("redirect:/admin/bills");
	}

	// ---------- Payments ----------

	@GetMapping("/payments")
	public ModelAndView payments() {
		List<Payment> list = paymentRepository.findAll();

		ModelAndView mv = new ModelAndView("admin/payments");
		mv.addObject("payments", list);
		mv.addObject("payableBills", billService.billRows());
		mv.addObject("totalPayments", list.size());
		mv.addObject("totalAmountCollected", total(list));
		mv.addObject("cashAmount", total(byMethod(list, "CASH")));
		mv.addObject("upiAmount", total(byMethod(list, "UPI")));
		mv.addObject("cardAndBankAmount", total(byMethod(list, "CARD")).add(total(byMethod(list, "BANK_TRANSFER"))));
		return mv;
	}

	@PostMapping("/payments/save")
	public ModelAndView savePayment(@RequestParam Integer billId, @RequestParam BigDecimal amount,
			@RequestParam String paymentMethod, HttpSession session) {
		try {
			billService.pay(billId, amount, paymentMethod);
			session.setAttribute("successMessage", "Payment saved");
		} catch (IllegalArgumentException e) {
			session.setAttribute("errorMessage", e.getMessage());
		}
		return new ModelAndView("redirect:/admin/payments");
	}

	// ---------- Helper methods ----------

	private int countAppointments(List<Appointment> list, String status) {
		int count = 0;
		for (Appointment a : list) {
			if (status.equals(a.getStatus())) {
				count++;
			}
		}
		return count;
	}

	private List<Payment> byMethod(List<Payment> list, String method) {
		List<Payment> result = new ArrayList<>();
		for (Payment p : list) {
			if (method.equals(p.getPaymentMethod())) {
				result.add(p);
			}
		}
		return result;
	}

	private BigDecimal total(List<Payment> list) {
		BigDecimal sum = BigDecimal.ZERO;
		for (Payment p : list) {
			sum = sum.add(p.getAmount());
		}
		return sum;
	}
}