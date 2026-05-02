package com.example.projects.ctask.models;


import java.time.LocalDateTime;
import java.util.UUID;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;

@Entity
@Table(name = "comentarios")
public class Mensaje {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Getter
    private UUID id;

    @ManyToOne
    @JoinColumn(name = "tarea_id")
    @Getter
    @Setter
    private Tarea tarea;

    @ManyToOne
    @JoinColumn(name = "usuario_id")
    @Getter
    @Setter
    private Usuario usuario;

    @Column(nullable = false)
    @Getter
    @Setter
    private String contenido;

    @Column
    @Getter
    @Setter
    private String tipoMensaje; // TEXTO, IMAGEN, ARCHIVO

    @Column
    @Getter
    @Setter
    private LocalDateTime fechaCreacion = LocalDateTime.now();

    public Mensaje(UUID id, Tarea tarea, Usuario usuario, String contenido, String tipoMensaje,
            LocalDateTime fechaCreacion) {
        this.id = id;
        this.tarea = tarea;
        this.usuario = usuario;
        this.contenido = contenido;
        this.tipoMensaje = tipoMensaje;
        this.fechaCreacion = fechaCreacion;
    }

    public Mensaje(Tarea tarea, Usuario usuario, String contenido, String tipoMensaje, LocalDateTime fechaCreacion) {
        this.tarea = tarea;
        this.usuario = usuario;
        this.contenido = contenido;
        this.tipoMensaje = tipoMensaje;
        this.fechaCreacion = fechaCreacion;
    }

    public Mensaje() {
    }


    @Override
    public String toString() {
        return "Mensaje [id=" + id + ", tarea=" + tarea + ", usuario=" + usuario + ", contenido=" + contenido
                + ", tipoMensaje=" + tipoMensaje + ", fechaCreacion=" + fechaCreacion + "]";
    }


}
