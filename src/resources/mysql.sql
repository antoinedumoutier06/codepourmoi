CREATE DATABASE IF NOT EXISTS codepourmoi;

USE codepourmoi;

CREATE TABLE role (
    rol_id INT AUTO_INCREMENT PRIMARY KEY,
    rol_libelle VARCHAR(100) NOT NULL
);

CREATE TABLE personne (
    per_matricule VARCHAR(50) PRIMARY KEY,
    per_nom VARCHAR(100) NOT NULL,
    per_prenom VARCHAR(100) NOT NULL,
    per_email VARCHAR(150) NOT NULL UNIQUE,
    per_mot_de_passe VARCHAR(255) NOT NULL,
    per_telephone VARCHAR(30),
    rol_id INT NOT NULL,
    CONSTRAINT fk_personne_role
        FOREIGN KEY (rol_id) REFERENCES role(rol_id)
);

CREATE TABLE formateur (
    per_matricule VARCHAR(50) PRIMARY KEY,
    for_experience INT NOT NULL DEFAULT 0,
    CONSTRAINT fk_formateur_personne
        FOREIGN KEY (per_matricule) REFERENCES personne(per_matricule)
        ON DELETE CASCADE
);

CREATE TABLE stagiaire (
    per_matricule VARCHAR(50) PRIMARY KEY,
    sta_niveau VARCHAR(100),
    sta_cpf DECIMAL(10, 2),
    CONSTRAINT fk_stagiaire_personne
        FOREIGN KEY (per_matricule) REFERENCES personne(per_matricule)
        ON DELETE CASCADE
);

CREATE TABLE stage (
    stg_id INT AUTO_INCREMENT PRIMARY KEY,
    stg_intitule VARCHAR(150) NOT NULL,
    stg_dateDebut DATE NOT NULL,
    sta_dateFin DATE NOT NULL,
    sta_nbPlace INT NOT NULL,
    sta_tarifCPF DECIMAL(10, 2),
    sta_tarifIndivduel DECIMAL(10, 2)
);

CREATE TABLE anime (
    per_matricule VARCHAR(50) NOT NULL,
    stg_id INT NOT NULL,
    PRIMARY KEY (per_matricule, stg_id),
    CONSTRAINT fk_anime_formateur
        FOREIGN KEY (per_matricule) REFERENCES formateur(per_matricule)
        ON DELETE CASCADE,
    CONSTRAINT fk_anime_stage
        FOREIGN KEY (stg_id) REFERENCES stage(stg_id)
        ON DELETE CASCADE
);

CREATE TABLE inscription (
    ins_id INT AUTO_INCREMENT PRIMARY KEY,
    ins_date DATE NOT NULL,
    ins_statut VARCHAR(50) NOT NULL,
    per_matricule VARCHAR(50) NOT NULL,
    stg_id INT NOT NULL,
    CONSTRAINT fk_inscription_stagiaire
        FOREIGN KEY (per_matricule) REFERENCES stagiaire(per_matricule),
    CONSTRAINT fk_inscription_stage
        FOREIGN KEY (stg_id) REFERENCES stage(stg_id)
);

CREATE USER IF NOT EXISTS 'admincode'@'localhost' IDENTIFIED BY 'admin';

GRANT ALL PRIVILEGES ON codepourmoi.* TO 'admincode'@'localhost';

FLUSH PRIVILEGES;

CREATE USER IF NOT EXISTS 'admincode'@'%' IDENTIFIED BY 'admin';

GRANT ALL PRIVILEGES ON codepourmoi.* TO 'admincode'@'%';

FLUSH PRIVILEGES;
