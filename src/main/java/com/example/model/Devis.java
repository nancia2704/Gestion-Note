package com.example.model;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import jakarta.persistence.*;

@Entity
@Table(name="devis")
public class Devis {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name="id_devis")
    private int idDevis;

    @ManyToOne
    @JoinColumn(name = "id_typedevis")
    private TypeDevis typedevis;

    @ManyToOne
    @JoinColumn(name = "id_demande")
    private Demande demande;

    @Column(name="daty")
    private Date daty;

    @ManyToOne 
    @JoinColumn(name = "id_statut")
    private Statut statut;

    @OneToMany(mappedBy="devis", cascade=CascadeType.ALL, fetch=FetchType.LAZY)
    private List<DevisDetail> details = new ArrayList<>();

    public List<DevisDetail> getDetails() {
        return details;
    }
    
    public void setDetails(List<DevisDetail> details) {
        this.details = details;
    }
    
    public int getIdDevis() {
        return idDevis;
    }

    public void setIdDevis(int idDevis) {
        this.idDevis = idDevis;
    }

    public TypeDevis getTypedevis() {
        return typedevis;
    }

    public void setTypedevis(TypeDevis typedevis) {
        this.typedevis = typedevis;
    }

    public Demande getDemande() {
        return demande;
    }

    public void setDemande(Demande demande) {
        this.demande = demande;
    }
   
    public Date getDaty() {
        return daty;
    }

    public void setDaty(Date daty) {
        this.daty = daty;
    }

    public Statut getStatut() {
        return statut;
    }

    public void setStatut(Statut statut) {
        this.statut = statut;
    }

  
}