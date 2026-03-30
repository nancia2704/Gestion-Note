package com.example.model;

import jakarta.persistence.*;

@Entity
@Table(name="devisdetail")
public class DevisDetail {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_devisdetail")
    private int idDevisDetail;

    @ManyToOne
    @JoinColumn(name = "id_devis")
    private Devis devis;

    @Column(name="libelle")
    private String libelle;

    @Column(name="quantite")
    private Integer  quantite;

    @Column(name="montant")
    private double montant;

    public int getIdDevisDetail() {
        return idDevisDetail;
    }

    public void setIdDevisDetail(int idDevisDetail) {
        this.idDevisDetail = idDevisDetail;
    }

    public Devis getDevis() {
        return devis;
    }

    public void setDevis(Devis devis) {
        this.devis = devis;
    }

    public String getLibelle() {
        return libelle;
    }

    public void setLibelle(String libelle) {
        this.libelle = libelle;
    }

    public Integer getQuantite() {
        return quantite;
    }

    public void setQuantite(Integer quantite) {
        this.quantite = quantite;
    }

    public double getMontant() {
        return montant;
    }

    public void setMontant(double montant) {
        this.montant = montant;
    }

}