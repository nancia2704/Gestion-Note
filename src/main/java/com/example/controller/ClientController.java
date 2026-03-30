package com.example.controller;

import com.example.service.ClientService;
import com.example.model.Client;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/clients")
public class ClientController {

    @Autowired
    private ClientService clientService;

   
    @GetMapping
    public String listClients(Model model) {
        List<Client> clients = clientService.getAll();
        model.addAttribute("currentPage", "clients");
        model.addAttribute("clients", clients);
        return "layout";
    }

 
    @GetMapping("/new")
    public String showForm(Model model) {
        model.addAttribute("client", new Client());
        model.addAttribute("currentPage", "AjoutClient");
        return "layout";
    }


    @PostMapping
    public String saveClient(@ModelAttribute Client client) {
        clientService.save(client);
        return "redirect:/clients";
    }

   
    @GetMapping("/edit/{id}")
    public String editClient(@PathVariable int id, Model model) {
        Client client = clientService.getById(id);
        model.addAttribute("client", client);
        model.addAttribute("currentPage", "ModifierClient");
        return "layout";
    }

   
    @GetMapping("/delete/{id}")
    public String deleteClient(@PathVariable int id) {
        clientService.delete(id);
        return "redirect:/clients";
    }
}
