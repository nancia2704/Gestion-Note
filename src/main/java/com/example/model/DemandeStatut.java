package com.example.model;


import java.util.Date;

import jakarta.persistence.*;


@Entity
@Table(name = "demande_statut")
public class DemandeStatut {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_demande_statut")
    private int idDemandeStatut;

    @ManyToOne
    @JoinColumn(name = "id_demande", nullable = false)
    private Demande demande;

   
    @ManyToOne
    @JoinColumn(name = "id_statut", nullable = false)
    private Statut statut;

  
    @Column(name = "daty")
    private Date daty;

    public int getIdDemandeStatut() {
        return idDemandeStatut;
    }


    public void setIdDemandeStatut(int idDemandeStatut) {
        this.idDemandeStatut = idDemandeStatut;
    }


    public Demande getDemande() {
        return demande;
    }


    public void setDemande(Demande demande) {
        this.demande = demande;
    }


    public Statut getStatut() {
        return statut;
    }


    public void setStatut(Statut statut) {
        this.statut = statut;
    }

    public Date getDaty() {
        return daty;
    }


    public void setDaty(Date daty) {
        this.daty = daty;
    }
    


}