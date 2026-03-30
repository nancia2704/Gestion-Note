package com.example.repository;

import com.example.model.Client;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ClientRepository extends JpaRepository<Client, Integer> {
    // Ici tu peux ajouter des méthodes personnalisées si nécessaire
}