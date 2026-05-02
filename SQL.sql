-- =========================
-- USUARIOS
-- =========================
CREATE TABLE usuarios (
    id UUID PRIMARY KEY,
    nombre_usuario VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password TEXT NOT NULL,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- PROYECTOS
-- =========================
CREATE TABLE proyectos (
    id UUID PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    propietario_id UUID REFERENCES usuarios(id) ON DELETE CASCADE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- MIEMBROS DEL PROYECTO
-- =========================
CREATE TABLE miembros_proyecto (
    id UUID PRIMARY KEY,
    usuario_id UUID REFERENCES usuarios(id) ON DELETE CASCADE,
    proyecto_id UUID REFERENCES proyectos(id) ON DELETE CASCADE,
    rol VARCHAR(20) NOT NULL,
    fecha_union TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(usuario_id, proyecto_id)
);

-- =========================
-- TAREAS
-- =========================
CREATE TABLE tareas (
    id UUID PRIMARY KEY,
    proyecto_id UUID REFERENCES proyectos(id) ON DELETE CASCADE,
    titulo VARCHAR(150) NOT NULL,
    descripcion TEXT,
    estado VARCHAR(20) DEFAULT 'ABIERTA',
    prioridad VARCHAR(20) DEFAULT 'MEDIA',
    creado_por UUID REFERENCES usuarios(id),
    asignado_a UUID REFERENCES usuarios(id),
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_limite TIMESTAMP
);

-- =========================
-- MENSAJES (CHAT)
-- =========================
CREATE TABLE mensajes (
    id UUID PRIMARY KEY,
    tarea_id UUID REFERENCES tareas(id) ON DELETE CASCADE,
    usuario_id UUID REFERENCES usuarios(id) ON DELETE CASCADE,
    contenido TEXT NOT NULL,
    tipo_mensaje VARCHAR(20) DEFAULT 'TEXTO',
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- MENSAJES LEÍDOS
-- =========================
CREATE TABLE mensajes_leidos (
    id UUID PRIMARY KEY,
    mensaje_id UUID REFERENCES mensajes(id) ON DELETE CASCADE,
    usuario_id UUID REFERENCES usuarios(id) ON DELETE CASCADE,
    fecha_lectura TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(mensaje_id, usuario_id)
);

-- =========================
-- ADJUNTOS
-- =========================
CREATE TABLE adjuntos (
    id UUID PRIMARY KEY,
    mensaje_id UUID REFERENCES mensajes(id) ON DELETE CASCADE,
    url_archivo TEXT NOT NULL,
    nombre_archivo VARCHAR(255),
    fecha_subida TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS mensajes;
DROP TABLE IF EXISTS conversaciones;
DROP TABLE IF EXISTS comentariosusuarios;
DROP TABLE IF EXISTS comentarios;
DROP TABLE IF EXISTS tareas;
DROP TABLE IF EXISTS usuarioscanales;
DROP TABLE IF EXISTS canales;
DROP TABLE IF EXISTS usuarios;
DROP TYPE IF EXISTS tipoconversacion;