package com.mydental.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.mydental.entity.Bill;

public interface BillRepository extends JpaRepository<Bill, Integer> {

}