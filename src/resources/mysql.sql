CREATE DATABASE IF NOT EXISTS codepourmoi;

USE codepourmoi;

CREATE TABLE IF NOT EXISTS utilisateur (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nom VARCHAR(100) NULL,
    mail VARCHAR(255) NULL,
    mot_de_passe VARCHAR(255) NULL,
    role VARCHAR(50) NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB;

CREATE USER IF NOT EXISTS 'admincode'@'localhost' IDENTIFIED BY 'admin';

GRANT ALL PRIVILEGES ON codepourmoi.* TO 'admincode'@'localhost';

FLUSH PRIVILEGES;

CREATE USER IF NOT EXISTS 'admincode'@'%' IDENTIFIED BY 'admin';

GRANT ALL PRIVILEGES ON codepourmoi.* TO 'admincode'@'localhost';

FLUSH PRIVILEGES;
