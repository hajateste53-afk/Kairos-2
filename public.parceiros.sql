-- Data for public.parceiros

BEGIN;

INSERT INTO "public"."parceiros" ("id", "name", "category", "description", "image_url", "website", "featured", "sort_order", "active", "created_at", "updated_at", "whatsapp")
VALUES
('34', 'Igreja ICM', 'Serviços', 'Uma igreja comprometida com a Palavra de Deus, acolhendo vidas e transformando corações. Venha fazer parte desta família de fé! Cultos de adoração, palavra e comunhão para toda a família.', 'https://storage.readdy-site.link/project_files/2bacc945-1277-4579-a45c-04beb782e61b/c2f79fcc-3dc5-4859-b9a3-df656f022da8_WhatsApp-Image-2026-06-17-at-10.48.16.jpeg', 'https://www.instagram.com/icmundial?igsh=MTI5YTY3d2hvMXRkNw==', 'true', '1', 'true', '2026-06-17 13:46:06.932635+00', '2026-06-17 17:45:46.365+00', NULL),
('35', 'Kairós Móveis', 'Imóveis', 'A única loja que vende em até 10x no carnê sem consulta é tratando com respeito todas as clientes e vivendo pelo propósito', 'https://storage.readdy-site.link/project_files/2bacc945-1277-4579-a45c-04beb782e61b/d1a165b9-81be-4926-95ee-5a88d2bf98b4_WhatsApp-Image-2026-06-17-at-10.46.34.jpeg', 'https://www.instagram.com/moveis_kairos?igsh=MXN2Z3k5c3JpNzZwag%3D%3D&utm_source=qr', 'true', '2', 'true', '2026-06-17 13:51:05.704528+00', '2026-06-17 17:46:48.316+00', '11965086747');

SELECT setval('public.parceiros_id_seq', 35, true);

COMMIT;

