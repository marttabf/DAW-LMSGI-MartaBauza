USE gym_rentals;
ALTER TABLE EQUIPMENT
    ADD COLUMN tier ENUM('Free', 'Normal', 'Premium') NOT NULL DEFAULT 'Normal';