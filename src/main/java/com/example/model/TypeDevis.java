package com.example.model;

import jakarta.persistence.*;

@Entity
@Table(name="typeDevis")
public class TypeDevis {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name="id_typedevis")
    private int idTypeDevis;

    @Column(name="libelle")
    private String libelle;

    public int getIdTypeDevis() {
        return idTypeDevis;
    }

    public void setIdTypeDevis(int idTypeDevis) {
        this.idTypeDevis = idTypeDevis;
    }

    public String getLibelle() {
        return libelle;
    }

    public void setLibelle(String libelle) {
        this.libelle = libelle;
    }

}