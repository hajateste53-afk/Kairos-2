-- Data for public.profiles

BEGIN;

INSERT INTO "public"."profiles" ("id", "role", "full_name", "created_at", "updated_at")
VALUES
('54c692f6-e5bc-40b1-a0c5-c0bc8f3b37e3', 'admin', 'MATEUS ', '2026-06-12 15:13:34.241763+00', '2026-06-12 15:15:18.636245+00'),
('d469ecf6-89c2-494c-9219-03bfa6a14f18', 'client', 'MATEUS ', '2026-06-12 15:43:16.138987+00', '2026-06-12 15:43:16.138987+00'),
('060d3b4f-e41f-4078-9830-ec2631e1500d', 'client', 'Mateus da Costa ', '2026-06-12 17:30:54.923656+00', '2026-06-12 17:30:54.923656+00'),
('ed2f44cb-fff7-4597-b777-43a85a139bfd', 'admin', 'Administrador Kairós', '2026-06-12 16:52:05.31785+00', '2026-08-13 18:18:04.723455+00'),
('daac6549-1bb5-4e81-91d6-da030b7b10d8', 'client', 'Mateus da costa', '2026-06-12 17:47:19.736756+00', '2026-06-12 17:47:19.736756+00'),
('ed630c22-ada9-449e-a03e-c906e06e4ca9', 'client', 'Mateus Costa', '2026-06-12 15:10:13.156992+00', '2026-08-13 19:00:43.131243+00');

COMMIT;

