package com.example.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.model.Devis;
import com.example.model.DevisDetail;
import com.example.repository.DevisDetailRepository;

@Service
public class DevisDetailService {

    @Autowired
private DevisDetailRepository detailRepo;

public void ajouterDetail(Devis devis, String libelle, Integer quantite, double montant) {

    if (quantite == null || quantite <= 0) {
        quantite = 1; // valeur par défaut
    }

    DevisDetail detail = new DevisDetail();
    detail.setDevis(devis);
    detail.setLibelle(libelle);
    detail.setQuantite(quantite);
    detail.setMontant(montant);

    detailRepo.save(detail);
}


    // Modifier un détail existant
    public void updateDetail(int idDetail, String libelle, int quantite, double montant) {
        DevisDetail detail = detailRepo.findById(idDetail).orElseThrow();
        detail.setLibelle(libelle);
        detail.setQuantite(quantite);
        detail.setMontant(montant);
        detailRepo.save(detail);
    }
    
    // Supprimer un détail
    public void deleteDetail(int idDetail) {
        detailRepo.deleteById(idDetail);
    }
}