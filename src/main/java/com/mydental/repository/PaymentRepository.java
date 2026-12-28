// PaymentRepository.java
package com.mydental.repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import com.mydental.entity.Bill;
import com.mydental.entity.Payment;

public interface PaymentRepository extends JpaRepository<Payment, Integer> {
	List<Payment> findByBill(Bill bill);
}