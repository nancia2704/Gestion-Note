package com.example.repository;

import com.example.model.Devis;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

public interface DevisRepository extends JpaRepository<Devis, Integer> {

    List<Devis> findByDemande_IdDemande(int idDemande);

    boolean existsByDemande_IdDemandeAndTypedevis_Libelle(int idDemande, String libelle);

    Devis findByDemande_IdDemandeAndTypedevis_Libelle(int idDemande, String libelle);

    Devis findTopByDemande_IdDemandeOrderByIdDevisDesc(int idDemande);

    List<Devis> findByStatut_Libelle(String libelle);

    List<Devis> findByTypedevis_Libelle(String libelle);

    Devis findByIdDevis(int idDevis);
}
