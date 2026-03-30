package com.example.service;

import com.example.model.TypeDevis;
import com.example.repository.TypeDevisRepository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class TypeDevisService {

    @Autowired
    private TypeDevisRepository typeDevisRepository;

    public List<TypeDevis> getAll() {
        return typeDevisRepository.findAll();
    }

  
    public TypeDevis getById(int id) {
        return typeDevisRepository.findById(id).orElse(null);
    }

    
    public TypeDevis getByLibelle(String libelle) {
        return typeDevisRepository.findByLibelle(libelle);
    }

  
    public TypeDevis save(TypeDevis typeDevis) {
        return typeDevisRepository.save(typeDevis);
    }

  
    public void delete(int id) {
        typeDevisRepository.deleteById(id);
    }
}
