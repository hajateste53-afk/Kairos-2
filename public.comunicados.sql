-- Data for public.comunicados

BEGIN;

INSERT INTO "public"."comunicados" ("id", "mensagem", "ativo", "created_at", "updated_at")
VALUES
('1', '', 'false', '2026-06-18 15:04:19.186016+00', '2026-06-18 15:04:19.186016+00');

SELECT setval('public.comunicados_id_seq', 1, true);

COMMIT;

