-- Data for public.config_landing

BEGIN;

INSERT INTO "public"."config_landing" ("id", "chave", "valor", "updated_at")
VALUES
('1', 'youtube_url', 'NHhddZo-exk', '2026-06-26 15:58:33.242+00');

SELECT setval('public.config_landing_id_seq', 1, true);

COMMIT;

