package com.example.service;

import java.time.LocalDate;
import java.util.Date;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.model.Demande;
import com.example.model.DemandeStatut;
import com.example.model.Devis;
import com.example.model.DevisDetail;
import com.example.model.Statut;
import com.example.model.TypeDevis;
import com.example.repository.DemandeRepository;
import com.example.repository.DemandeStatutRepository;
import com.example.repository.DevisDetailRepository;
import com.example.repository.DevisRepository;
import com.example.repository.StatutRepository;
import com.example.repository.TypeDevisRepository;

@Service
public class DevisService {
    @Autowired
private DevisRepository devisRepo;

@Autowired
private DemandeRepository demandeRepo;

@Autowired
private TypeDevisRepository typeRepo;

@Autowired
private StatutRepository statutRepo;

@Autowired
private DevisDetailRepository detailRepo;

@Autowired
private DemandeStatutRepository demandeStatutRepo;

public List<Devis> getAll() {
    return devisRepo.findAll();
}

public List<DevisDetail> getDetails(Devis devis) {
        return detailRepo.findByDevis(devis);
    }

    public double getTotal(Devis devis) {
        List<DevisDetail> details = detailRepo.findByDevis(devis);
        double total = 0.0;
        for (DevisDetail d : details) {
            total += d.getMontant() * d.getQuantite(); // prend en compte la quantité
        }
        return total;
    }
    

private Devis getDevisEtude(int idDemande) {
    return devisRepo.findByDemande_IdDemandeAndTypedevis_Libelle(idDemande, "ETUDE");
}

// Créer un devis
public Devis creerDevis(int idDemande, int idTypeDevis) {
    // Récupérer la demande
    Demande demande = demandeRepo.findById(idDemande)
        .orElseThrow(() -> new RuntimeException("Demande introuvable"));

    // Récupérer le type de devis
    TypeDevis type = typeRepo.findById(idTypeDevis)
        .orElseThrow(() -> new RuntimeException("TypeDevis introuvable"));

    // Créer le devis
    Devis devis = new Devis();
    devis.setDemande(demande);
    devis.setTypedevis(type);

    // ⚡ Statut par défaut : "CREE"
    Statut statut = statutRepo.findByLibelle("CREE");
    devis.setStatut(statut);

    devis.setDaty(new Date());  

    // Sauvegarder dans la base
    return devisRepo.save(devis);
}


// Ajouter un détail
public DevisDetail ajouterDetail(Devis devis, String libelle, int quantite, Double montant) {
    DevisDetail detail = new DevisDetail();
    detail.setDevis(devis);
    detail.setLibelle(libelle);
    detail.setQuantite(quantite);
    detail.setMontant(montant);
    return detailRepo.save(detail);
}

// Supprimer tous les détails d'un devis
public void deleteAllDetails(int idDevis) {
    Devis devis = devisRepo.findById(idDevis).orElseThrow();
    List<DevisDetail> details = detailRepo.findByDevis(devis);
    detailRepo.deleteAll(details);
}


public void validerEtude(int idDemande) {

    Devis etude = devisRepo
            .findByDemande_IdDemandeAndTypedevis_Libelle(idDemande, "ETUDE");

    if (etude == null) {
        throw new RuntimeException("Devis étude introuvable");
    }

    Statut statutValide = statutRepo.findByLibelle("VALIDE");
    if (statutValide == null) {
        throw new RuntimeException("Statut VALIDE introuvable");
    }

    etude.setStatut(statutValide);
    devisRepo.save(etude);
}

public void payerEtude(int idDemande) {

    Devis etude = devisRepo
            .findByDemande_IdDemandeAndTypedevis_Libelle(idDemande, "ETUDE");

    if (etude == null) {
        throw new RuntimeException("Devis étude introuvable");
    }

    Statut statutPaye = statutRepo.findByLibelle("PAYE");
    if (statutPaye == null) {
        throw new RuntimeException("Statut PAYE introuvable");
    }

    etude.setStatut(statutPaye);
    devisRepo.save(etude);
}

public boolean peutContinuer(int idDemande) {

    Devis etude = devisRepo
            .findByDemande_IdDemandeAndTypedevis_Libelle(idDemande, "ETUDE");

    return etude != null &&
           etude.getStatut() != null &&
           "VALIDE".equals(etude.getStatut().getLibelle());
}


    public Devis getDevisById(int id) {
        return devisRepo.findById(id)
                .orElseThrow(() -> new RuntimeException("Devis introuvable"));
    }
    
    public void updateDevisType(int idDevis, int idTypeDevis) {
        Devis devis = devisRepo.findById(idDevis).orElseThrow();
        TypeDevis type = typeRepo.findById(idTypeDevis).orElseThrow();
        devis.setTypedevis(type);
        devisRepo.save(devis);
    }
    
    
    public void deleteDevis(int id) {
        Devis d = getDevisById(id);
        devisRepo.delete(d);
    }
    
// public Devis creerDevisForage(int idDemande) {

//     // 1. Récupérer devis étude
//     Devis etude = devisRepo
//             .findByDemande_IdDemandeAndTypedevis_Libelle(idDemande, "ETUDE");

//     if (etude == null) {
//         throw new RuntimeException("Devis étude introuvable");
//     }

//     // 2. Vérifier que l'étude est validée (IMPORTANT métier)
//     if (!etude.getStatut().getLibelle().equals("VALIDE")) {
//         throw new RuntimeException("L'étude n'est pas encore validée");
//     }

//     // 3. Récupérer type FORAGE
//     TypeDevis typeForage = typeRepo.findByLibelle("FORAGE");
//     if (typeForage == null) {
//         throw new RuntimeException("Type FORAGE introuvable en base");
//     }

//     // 4. Récupérer statut
//     Statut statut = statutRepo.findByLibelle("EN_COURS");
//     if (statut == null) {
//         throw new RuntimeException("Statut EN_COURS introuvable en base");
//     }

//     // 5. Créer devis forage
//     Devis devis = new Devis();
//     devis.setDemande(etude.getDemande());
//     devis.setTypedevis(typeForage);
//     devis.setStatut(statut);
//     devis.setDaty(new Date());

//     return devisRepo.save(devis);
// }

}
