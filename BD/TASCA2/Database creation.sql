CREATE DATABASE IF NOT EXISTS gym_rentals;
USE gym_rentals;

CREATE TABLE CLIENT (
    client_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    registration_date DATE NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone_number VARCHAR(20) NOT NULL
);

CREATE TABLE EQUIPMENT (
    equipment_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    brand VARCHAR(60) NOT NULL,
    category ENUM('Free Weight', 'Cardio', 'Strength') NOT NULL,
    availability BOOLEAN NOT NULL DEFAULT TRUE,
    quantity INT NOT NULL,
    CONSTRAINT chk_equipment_quantity CHECK (quantity > 0)
);

CREATE TABLE RENT (
    rent_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    equipment_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NULL,
    CONSTRAINT fk_rent_client FOREIGN KEY (client_id)
        REFERENCES CLIENT (client_id),
    CONSTRAINT fk_rent_equipment FOREIGN KEY (equipment_id)
        REFERENCES EQUIPMENT (equipment_id)
);
