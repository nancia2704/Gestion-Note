package com.example.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.model.Devis;
import com.example.service.DevisDetailService;
import com.example.service.DevisService;

@Controller
@RequestMapping("/devis")
public class DevisDetailController {

    @Autowired
    private DevisService devisService;

    @Autowired
    private DevisDetailService detailService;

    // ---------------- Ajouter un détail ----------------
    @PostMapping("/{idDevis}/detail/add")
    public String addDetail(@PathVariable int idDevis,
                            @RequestParam String libelle,
                            @RequestParam int quantite,       // <--- ajouté
                            @RequestParam double montant) {
        Devis devis = devisService.getDevisById(idDevis);
        detailService.ajouterDetail(devis, libelle, quantite, montant);
        return "redirect:/devis";
    }
    
    // ---------------- Modifier un détail ----------------
    @PostMapping("/detail/update")
    public String updateDetail(@RequestParam int idDetail,
                               @RequestParam String libelle,
                               @RequestParam int quantite,        // <--- ajouté
                               @RequestParam double montant) {
        detailService.updateDetail(idDetail, libelle, quantite, montant);
        return "redirect:/devis";
    }
    

    // ---------------- Supprimer un détail ----------------
    @GetMapping("/detail/delete/{idDetail}")
    public String deleteDetail(@PathVariable int idDetail) {
        detailService.deleteDetail(idDetail);
        return "redirect:/devis";
    }
}