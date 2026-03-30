package com.example.model;


import jakarta.persistence.*;

@Entity
@Table(name="travaux")
public class Travaux {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name="id_travaux")
    private int idTravaux;

    @ManyToOne
    @JoinColumn(name="id_demande")
    private Demande demande;


    public int getIdTravaux() {
        return idTravaux;
    }

    public void setIdTravaux(int idTravaux) {
        this.idTravaux = idTravaux;
    }

    public Demande getDemande() {
        return demande;
    }

    public void setDemande(Demande demande) {
        this.demande = demande;
    }
    
}