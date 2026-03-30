package com.example.controller;

import com.example.service.DevisService;
import com.example.model.Demande;
import com.example.model.Devis;
import com.example.model.TypeDevis;
import com.example.repository.DemandeRepository;
import com.example.repository.TypeDevisRepository;
import com.example.repository.DevisRepository;
import com.example.service.DemandeService;
import com.example.service.TypeDevisService;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequestMapping("/devis")
public class DevisController {

    @Autowired
    private DevisService devisService;

    @Autowired
    private DemandeService demandeService;

    @Autowired 
    private DevisRepository devisRepo;

    @Autowired
    private TypeDevisService typeDevisService;


    @Autowired
    private DemandeRepository demandeRepo; // injecte le repository Demande

    @Autowired
    private TypeDevisRepository typeRepo; 

    // ================= LISTE DEVIS =================
    @GetMapping
    public String list(Model model) {
        List<Devis> devisList = devisRepo.findAll();
        model.addAttribute("devis", devisList);
        model.addAttribute("currentPage", "devis"); // <-- jsp spécifique du contenu
        return "layout";
    }
    
    // ================= FORM AJOUT =================
    @GetMapping("/new")
    public String newDevis(Model model) {
        model.addAttribute("demandes", demandeService.getAll());
        model.addAttribute("types", typeDevisService.getAll());
        model.addAttribute("currentPage", "AjoutDevis");
        return "layout";
    }

    // ================= SAVE DEVIS =================
    @PostMapping("/save")
public String save(@RequestParam int idDemande,
                   @RequestParam int idTypeDevis,
                   @RequestParam("libelle") List<String> libelles,
                   @RequestParam("montant") List<Double> montants,
                   @RequestParam("quantite") List<Integer> quantites) {

    // Créer le devis
    Devis devis = devisService.creerDevis(idDemande, idTypeDevis);

    // Ajouter les détails
    if (libelles != null && montants != null && quantites != null
        && libelles.size() == montants.size() && libelles.size() == quantites.size()) {

        for (int i = 0; i < libelles.size(); i++) {
            devisService.ajouterDetail(devis, libelles.get(i), quantites.get(i), montants.get(i));
        }
    }

    return "redirect:/devis";
}

    
 @GetMapping("/edit/{id}")
public String editDevis(@PathVariable int id, Model model) {
    Devis devis = devisService.getDevisById(id);
    List<Demande> demandes = demandeRepo.findAll();
    List<TypeDevis> types = typeRepo.findAll(); // doit récupérer la liste depuis la base

    model.addAttribute("devis", devis);
    model.addAttribute("demandes", demandes);
    model.addAttribute("types", types); //
    return "ModifierDevis"; 
}

@PostMapping("/update")
public String update(@RequestParam int idDevis,
                     @RequestParam int idTypeDevis,
                     @RequestParam("libelle") List<String> libelles,
                     @RequestParam("montant") List<Double> montants,
                     @RequestParam("quantite") List<Integer> quantites) {

    // Mettre à jour le type de devis
    devisService.updateDevisType(idDevis, idTypeDevis);

    // Supprimer les anciens détails
    devisService.deleteAllDetails(idDevis);

    // Ajouter les nouveaux détails
    Devis devis = devisService.getDevisById(idDevis);
    for (int i = 0; i < libelles.size(); i++) {
        devisService.ajouterDetail(devis, libelles.get(i), quantites.get(i), montants.get(i));
    }

    return "redirect:/devis";
}


        @GetMapping("/delete/{id}")
        public String delete(@PathVariable("id") int id) {
          
            devisService.deleteAllDetails(id);
        
           
            devisService.deleteDevis(id);
        
            return "redirect:/devis";
        }
        
}

   


