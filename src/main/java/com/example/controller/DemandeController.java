package com.example.controller;

import com.example.model.Demande;
import com.example.service.DemandeService;
import com.example.service.ClientService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/demandes")
public class DemandeController {

    @Autowired
    private DemandeService demandeService;

    @Autowired
    private ClientService clientService;

   
    @GetMapping
    public String list(Model model) {
        model.addAttribute("demandes", demandeService.getAll());
        model.addAttribute("currentPage", "demandes");
        return "layout";
    }

 
    @GetMapping("/new")
    public String newDemande(Model model) {
        model.addAttribute("demande", new Demande());
        model.addAttribute("clients", clientService.getAll()); 
        model.addAttribute("currentPage", "AjoutDemande");
        return "layout";
    }

   
    @PostMapping
    public String save(@ModelAttribute Demande demande) {
        demandeService.save(demande);
        return "redirect:/demandes";
    }

   
    @GetMapping("/edit/{id}")
    public String edit(@PathVariable int id, Model model) {
        model.addAttribute("demande", demandeService.getById(id));
        model.addAttribute("clients", clientService.getAll());
        model.addAttribute("currentPage", "ModifierDemande");
        return "layout";
    }

  
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable int id) {
        demandeService.delete(id);
        return "redirect:/demandes";
    }
}
