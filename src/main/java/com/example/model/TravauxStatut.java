package com.example.model;

import java.util.Date;

import jakarta.persistence.*;

@Entity
@Table(name="travaux_statut")
public class TravauxStatut {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name="id_travaux_statut")
    private int id;

    @ManyToOne
    @JoinColumn(name="id_travaux")
    private Travaux travaux;

    @ManyToOne
    @JoinColumn(name="id_statut")
    private Statut statut;

    @Column(name="date")
    private Date date;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Travaux getTravaux() {
        return travaux;
    }

    public void setTravaux(Travaux travaux) {
        this.travaux = travaux;
    }

    public Statut getStatut() {
        return statut;
    }

    public void setStatut(Statut statut) {
        this.statut = statut;
    }

    public Date getDate() {
        return date;
    }

    public void setDate(Date date) {
        this.date = date;
    }

   
}
