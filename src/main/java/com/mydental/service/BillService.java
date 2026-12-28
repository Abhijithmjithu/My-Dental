package com.mydental.service;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.mydental.entity.Bill;
import com.mydental.entity.Consultation;
import com.mydental.entity.Patient;
import com.mydental.entity.Payment;
import com.mydental.repository.BillRepository;
import com.mydental.repository.ConsultationRepository;
import com.mydental.repository.PatientRepository;
import com.mydental.repository.PaymentRepository;

@Service
public class BillService {

	@Autowired
	private BillRepository billRepository;

	@Autowired
	private PaymentRepository paymentRepository;

	@Autowired
	private PatientRepository patientRepository;

	@Autowired
	private ConsultationRepository consultationRepository;

	public BigDecimal paidAmount(Bill bill) {

		BigDecimal total = BigDecimal.ZERO;

		for (Payment payment : paymentRepository.findByBill(bill)) {
			total = total.add(payment.getAmount());
		}

		return total;
	}

	public List<Map<String, Object>> billRows() {

		List<Map<String, Object>> rows = new ArrayList<>();

		for (Bill bill : billRepository.findAll()) {

			BigDecimal paid = paidAmount(bill);

			Map<String, Object> row = new HashMap<>();
			row.put("bill", bill);
			row.put("paidAmount", paid);
			row.put("balance", bill.getTotalAmount().subtract(paid));

			rows.add(row);
		}

		return rows;
	}

	public void createBill(Bill bill, Integer patientId, Integer consultationId) {

		Optional<Patient> patientResult = patientRepository.findById(patientId);

		if (patientResult.isEmpty()) {
			throw new IllegalArgumentException("Patient not found");
		}

		bill.setPatient(patientResult.get());

		// The consultation is optional
		if (consultationId != null) {

			Optional<Consultation> result = consultationRepository.findById(consultationId);

			if (result.isEmpty()) {
				throw new IllegalArgumentException("Consultation not found");
			}

			Consultation consultation = result.get();

			if (!consultation.getPatient().getPatientId().equals(patientId)) {
				throw new IllegalArgumentException("Consultation belongs to another patient");
			}

			bill.setConsultation(consultation);
		}

		// Calculate the total here instead of trusting the form
		BigDecimal quantity = BigDecimal.valueOf(bill.getQuantity());
		bill.setTotalAmount(bill.getPrice().multiply(quantity));

		billRepository.save(bill);
	}

	@Transactional
	public void pay(Integer billId, BigDecimal amount, String method) {

		Optional<Bill> result = billRepository.findById(billId);

		if (result.isEmpty()) {
			throw new IllegalArgumentException("Bill not found");
		}

		Bill bill = result.get();
		BigDecimal balance = bill.getTotalAmount().subtract(paidAmount(bill));

		if (amount.compareTo(BigDecimal.ZERO) <= 0 || amount.compareTo(balance) > 0) {
			throw new IllegalArgumentException("Amount must be more than 0 and at most " + balance);
		}

		Payment payment = new Payment();
		payment.setBill(bill);
		payment.setAmount(amount);
		payment.setPaymentMethod(method);
		paymentRepository.save(payment);

		if (amount.compareTo(balance) == 0) {
			bill.setStatus("PAID");
		} else {
			bill.setStatus("PARTIAL");
		}

		billRepository.save(bill);
	}
}