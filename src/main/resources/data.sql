-- ===============================
-- ROLES
-- ===============================

INSERT INTO roles (id, name) VALUES (1, 'AFFILIATE');
INSERT INTO roles (id, name) VALUES (2, 'ADMIN');


-- ===============================
-- USUARIO DE PRUEBA
-- password = 123456 (bcrypt)
-- ===============================

INSERT INTO users (id, email, nombre, hashed_password, role_id)
VALUES (
'11111111-1111-1111-1111-111111111111',
'test@demo.com',
'Usuario Test',
'$2a$10$Dow1oF3u8N0qV9fR2zG7J.VZfY7n3hZq1nK0Z7nY9z2p5j8hQWQ3y',
1
);


-- ===============================
-- SLOT DISPONIBLE
-- ===============================

INSERT INTO available_slot_instance (
id,
professional_id,
site_id,
start_at,
end_at,
status
)
VALUES (
'44444444-4444-4444-4444-444444444444',
'22222222-2222-2222-2222-222222222222',
'33333333-3333-3333-3333-333333333333',
'2026-06-01T10:00:00Z',
'2026-06-01T10:30:00Z',
'available'
);


-- ===============================
-- SLOT YA OCUPADO
-- ===============================

INSERT INTO available_slot_instance (
id,
professional_id,
site_id,
start_at,
end_at,
status
)
VALUES (
'55555555-5555-5555-5555-555555555555',
'22222222-2222-2222-2222-222222222222',
'33333333-3333-3333-3333-333333333333',
'2026-06-01T11:00:00Z',
'2026-06-01T11:30:00Z',
'booked'
);