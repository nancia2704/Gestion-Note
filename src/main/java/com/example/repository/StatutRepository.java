package com.example.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.model.Statut;

public interface StatutRepository extends JpaRepository<Statut, Integer> {

    Statut findByLibelle(String libelle);
}
