ALTER TABLE EQUIPMENT
    ADD CONSTRAINT chk_equipment_quantity_min3 CHECK (quantity >= 3);