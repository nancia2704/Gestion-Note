package com.example.service;

import com.example.model.Demande;
import com.example.repository.DemandeRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class DemandeService {

    @Autowired
    private DemandeRepository demandeRepository;

    public Demande save(Demande demande) {
        return demandeRepository.save(demande);
    }

    public List<Demande> getAll() {
        return demandeRepository.findAll();
    }

    public Demande getById(int id) {
        return demandeRepository.findById(id).orElse(null);
    }

    public void delete(int id) {
        demandeRepository.deleteById(id);
    }
}
