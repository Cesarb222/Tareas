package com.example.projects.ctask.controllers;


import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.example.projects.ctask.Services.UsuarioService;
import com.example.projects.ctask.models.Usuario;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;




@RestController
@RequestMapping("usuarios")
public class UsuarioController {

    @Autowired
    private UsuarioService usuarioService;

    @PostMapping("/add")
    public ResponseEntity<?> addUser(@RequestBody Usuario user) {
        Usuario respuesta = usuarioService.addUser(user);
        if(respuesta != null) return ResponseEntity.ok(respuesta);
        else return ResponseEntity.status(400).build();
    }
    
}
