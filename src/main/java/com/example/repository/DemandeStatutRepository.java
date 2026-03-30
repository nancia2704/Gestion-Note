package com.example.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.example.model.DemandeStatut;

@Repository
public interface DemandeStatutRepository extends JpaRepository<DemandeStatut, Integer> {
    
    // Récupère tous les statuts d’une demande triés par date descendante
    List<DemandeStatut> findByDemande_IdDemandeOrderByDatyDesc(int idDemande);
    
    // Optionnel : récupère le dernier statut directement
    default DemandeStatut findLastByDemandeId(int idDemande) {
        List<DemandeStatut> list = findByDemande_IdDemandeOrderByDatyDesc(idDemande);
        return list.isEmpty() ? null : list.get(0);
    }
}
