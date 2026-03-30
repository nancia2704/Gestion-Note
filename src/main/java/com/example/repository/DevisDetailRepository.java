package com.example.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.model.Devis;
import com.example.model.DevisDetail;

public interface DevisDetailRepository extends JpaRepository<DevisDetail, Integer> {
        List<DevisDetail> findByDevis(Devis devis);

    List<DevisDetail> findByDevis_IdDevis(int idDevis);
    
}