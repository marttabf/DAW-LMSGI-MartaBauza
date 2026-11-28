ALTER TABLE CLIENT
    ADD CONSTRAINT chk_client_registration_date CHECK (registration_date > '2026-03-13');