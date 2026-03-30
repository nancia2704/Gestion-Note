package com.example.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.model.TypeDevis;

public interface TypeDevisRepository extends JpaRepository<TypeDevis, Integer> {

    TypeDevis findByLibelle(String libelle);
}