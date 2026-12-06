-- Readdy self-host Supabase schema export

BEGIN;

CREATE SCHEMA IF NOT EXISTS "public";

CREATE SEQUENCE IF NOT EXISTS public.catalogo_categorias_id_seq;

CREATE SEQUENCE IF NOT EXISTS public.comunicados_id_seq;

CREATE SEQUENCE IF NOT EXISTS public.config_landing_id_seq;

CREATE SEQUENCE IF NOT EXISTS public.order_headers_id_seq;

CREATE SEQUENCE IF NOT EXISTS public.order_items_id_seq;

CREATE SEQUENCE IF NOT EXISTS public.parceiros_id_seq;

CREATE SEQUENCE IF NOT EXISTS public.product_categories_id_seq;

CREATE SEQUENCE IF NOT EXISTS public.product_custom_fields_id_seq;

CREATE SEQUENCE IF NOT EXISTS public.product_custom_values_id_seq;

CREATE SEQUENCE IF NOT EXISTS public.product_items_id_seq;

CREATE SEQUENCE IF NOT EXISTS public.product_skus_id_seq;

CREATE SEQUENCE IF NOT EXISTS public.product_variants_id_seq;

CREATE SEQUENCE IF NOT EXISTS public.solicitacoes_parceiro_id_seq;

CREATE SEQUENCE IF NOT EXISTS public.whatsapp_mensagens_id_seq;

CREATE TABLE IF NOT EXISTS public.carnes (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  legacy_id text,
  product_name text NOT NULL,
  total_value numeric(12,2) NOT NULL,
  parcelas_count integer NOT NULL,
  parcelas_value numeric(12,2) NOT NULL,
  client_id uuid,
  client_name text,
  status text DEFAULT 'pending'::text,
  link text,
  payment_day integer,
  created_at timestamp with time zone DEFAULT now(),
  updated_at timestamp with time zone DEFAULT now(),
  start_date date,
  total_paid numeric(12,2) DEFAULT 0,
  total_pending numeric(12,2) DEFAULT 0,
  signature_data text,
  delivery_confirmed_at timestamp with time zone,
  delivery_date date,
  delivery_time text,
  delivery_status text DEFAULT 'awaiting_delivery'::text,
  delivery_link text,
  photo_only boolean DEFAULT false,
  CONSTRAINT carnes_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.catalogo_categorias (
  id bigint DEFAULT nextval('catalogo_categorias_id_seq'::regclass) NOT NULL,
  nome text NOT NULL,
  icone text DEFAULT 'ri-store-line'::text,
  sort_order integer DEFAULT 0,
  active boolean DEFAULT true,
  created_at timestamp with time zone DEFAULT now(),
  updated_at timestamp with time zone DEFAULT now(),
  CONSTRAINT catalogo_categorias_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.catalogo_items (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  name text NOT NULL,
  description text,
  price numeric(12,2),
  image_url text,
  category text DEFAULT 'Geral'::text,
  whatsapp text,
  active boolean DEFAULT true,
  sort_order integer DEFAULT 0,
  created_at timestamp with time zone DEFAULT now(),
  updated_at timestamp with time zone DEFAULT now(),
  parcelas integer DEFAULT 1,
  valor_parcela numeric(12,2),
  categories jsonb DEFAULT '[]'::jsonb,
  CONSTRAINT catalogo_items_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.client_photos (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  client_id uuid NOT NULL,
  photo_type text NOT NULL,
  data text NOT NULL,
  content_type text DEFAULT 'image/jpeg'::text,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT client_photos_photo_type_check CHECK (photo_type = ANY (ARRAY['selfie'::text, 'rg_front'::text, 'rg_back'::text])),
  CONSTRAINT client_photos_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.clients (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  carne_id text,
  full_name text NOT NULL,
  cpf text,
  rg text,
  birth_date date,
  whatsapp text,
  email text,
  password_hash text,
  cep text,
  street text,
  neighborhood text,
  city text,
  state text,
  address_number text,
  residence_type text DEFAULT 'casa'::text,
  condominio text,
  bloco text,
  apartamento text,
  address_info text,
  marital_status text DEFAULT 'solteiro'::text,
  spouse_name text,
  spouse_phone text,
  relative_name text,
  relative_phone text,
  payment_day integer DEFAULT 7,
  selfie_url text,
  rg_front_url text,
  rg_back_url text,
  status text DEFAULT 'awaiting_approval'::text,
  score integer DEFAULT 0,
  score_level text DEFAULT 'bronze'::text,
  created_at timestamp with time zone DEFAULT now(),
  updated_at timestamp with time zone DEFAULT now(),
  limite_credito numeric(12,2) DEFAULT 1600.00,
  employment_status text,
  empresa_name text,
  empresa_address text,
  limite_bloqueado_ate date,
  dias_carencia integer DEFAULT 20,
  limite_liberado_manual_em timestamp with time zone,
  CONSTRAINT clients_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.comunicados (
  id bigint DEFAULT nextval('comunicados_id_seq'::regclass) NOT NULL,
  mensagem text DEFAULT ''::text NOT NULL,
  ativo boolean DEFAULT false NOT NULL,
  created_at timestamp with time zone DEFAULT now(),
  updated_at timestamp with time zone DEFAULT now(),
  CONSTRAINT comunicados_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.config_landing (
  id bigint DEFAULT nextval('config_landing_id_seq'::regclass) NOT NULL,
  chave text NOT NULL,
  valor text NOT NULL,
  updated_at timestamp with time zone DEFAULT now(),
  CONSTRAINT config_landing_pkey PRIMARY KEY (id),
  CONSTRAINT config_landing_chave_key UNIQUE (chave)
);

CREATE TABLE IF NOT EXISTS public.entregas (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  carne_id uuid NOT NULL,
  client_id uuid NOT NULL,
  delivery_date date,
  delivery_time time without time zone,
  status text DEFAULT 'awaiting'::text NOT NULL,
  confirmation_token text,
  confirmation_link_used boolean DEFAULT false NOT NULL,
  delivery_cpf text,
  delivery_signature text,
  delivery_confirmed_at timestamp with time zone,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT entregas_status_check CHECK (status = ANY (ARRAY['awaiting'::text, 'on_route'::text, 'delivered'::text])),
  CONSTRAINT entregas_pkey PRIMARY KEY (id),
  CONSTRAINT entregas_confirmation_token_key UNIQUE (confirmation_token)
);

CREATE TABLE IF NOT EXISTS public.historico_clientes (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  client_id uuid NOT NULL,
  registro_anterior jsonb NOT NULL,
  registro_novo jsonb NOT NULL,
  campos_alterados jsonb DEFAULT '[]'::jsonb NOT NULL,
  alterado_por text DEFAULT 'cliente'::text NOT NULL,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT historico_clientes_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.historico_credito (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  client_id uuid NOT NULL,
  parcela_id uuid,
  valor_antes numeric(12,2) NOT NULL,
  valor_aumento numeric(12,2) NOT NULL,
  valor_depois numeric(12,2) NOT NULL,
  motivo text NOT NULL,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT historico_credito_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.historico_vencimento (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  parcela_id uuid,
  vencimento_anterior date NOT NULL,
  vencimento_novo date NOT NULL,
  motivo text NOT NULL,
  data_alteracao date DEFAULT CURRENT_DATE NOT NULL,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT historico_vencimento_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.notificacoes (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  titulo text NOT NULL,
  mensagem text NOT NULL,
  tipo text DEFAULT 'payment'::text NOT NULL,
  lida boolean DEFAULT false NOT NULL,
  parcela_id uuid,
  carne_id uuid,
  client_id uuid,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  dados jsonb,
  status text DEFAULT 'pendente'::text,
  CONSTRAINT notificacoes_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.observacoes (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  parcela_id uuid,
  texto text NOT NULL,
  data date DEFAULT CURRENT_DATE NOT NULL,
  created_at timestamp with time zone DEFAULT now(),
  nova_data date,
  CONSTRAINT observacoes_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.order_headers (
  id bigint DEFAULT nextval('order_headers_id_seq'::regclass) NOT NULL,
  customer_id text,
  status text,
  customer_notes text,
  admin_notes text,
  tracking_number text,
  currency text DEFAULT 'USD'::text NOT NULL,
  shipping_total numeric(12,2) DEFAULT 0,
  tax_total numeric(12,2) DEFAULT 0,
  subtotal_items numeric(12,2) DEFAULT 0,
  discount_price numeric(12,2) DEFAULT 0,
  payment_provider text,
  checkout_session_id text,
  payment_id text,
  recipient jsonb DEFAULT '{}'::jsonb NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT order_headers_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.order_items (
  id bigint DEFAULT nextval('order_items_id_seq'::regclass) NOT NULL,
  order_id bigint NOT NULL,
  product_id text NOT NULL,
  product_name text NOT NULL,
  sku_id text,
  sku_label text,
  quantity integer DEFAULT 1 NOT NULL,
  unit_price numeric(12,2) NOT NULL,
  final_price numeric(12,2) DEFAULT 0,
  subtotal numeric(12,2) DEFAULT 0,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT order_items_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.parceiros (
  id bigint DEFAULT nextval('parceiros_id_seq'::regclass) NOT NULL,
  name text NOT NULL,
  category text NOT NULL,
  description text NOT NULL,
  image_url text NOT NULL,
  website text,
  featured boolean DEFAULT false,
  sort_order integer DEFAULT 0,
  active boolean DEFAULT true,
  created_at timestamp with time zone DEFAULT now(),
  updated_at timestamp with time zone DEFAULT now(),
  whatsapp text,
  CONSTRAINT parceiros_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.parcelas (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  legacy_id text,
  carne_id uuid,
  numero integer NOT NULL,
  valor numeric(12,2) NOT NULL,
  vencimento date NOT NULL,
  vencimento_original date NOT NULL,
  status text DEFAULT 'pending'::text,
  data_pagamento date,
  created_at timestamp with time zone DEFAULT now(),
  updated_at timestamp with time zone DEFAULT now(),
  mp_preference_id text,
  mp_payment_id text,
  pago_em timestamp with time zone,
  CONSTRAINT parcelas_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.product_categories (
  id bigint DEFAULT nextval('product_categories_id_seq'::regclass) NOT NULL,
  name text NOT NULL,
  sort_order integer DEFAULT 0,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT product_categories_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.product_custom_fields (
  id bigint DEFAULT nextval('product_custom_fields_id_seq'::regclass) NOT NULL,
  name text NOT NULL,
  field_type text DEFAULT 'text'::text NOT NULL,
  options jsonb DEFAULT '[]'::jsonb,
  required boolean DEFAULT false NOT NULL,
  sort_order integer DEFAULT 0,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT product_custom_fields_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.product_custom_values (
  id bigint DEFAULT nextval('product_custom_values_id_seq'::regclass) NOT NULL,
  product_id bigint NOT NULL,
  field_id bigint NOT NULL,
  value text DEFAULT ''::text,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT product_custom_values_pkey PRIMARY KEY (id),
  CONSTRAINT product_custom_values_product_id_field_id_key UNIQUE (product_id, field_id)
);

CREATE TABLE IF NOT EXISTS public.product_items (
  id bigint DEFAULT nextval('product_items_id_seq'::regclass) NOT NULL,
  name text NOT NULL,
  category_id bigint,
  status text DEFAULT 'draft'::text NOT NULL,
  description text,
  pricing_mode integer DEFAULT 0,
  currency text DEFAULT 'USD'::text NOT NULL,
  price numeric(12,2) DEFAULT 0,
  stock integer DEFAULT 0,
  discount_enabled boolean DEFAULT false NOT NULL,
  discount_price numeric(12,2) DEFAULT NULL::numeric,
  media jsonb DEFAULT '[]'::jsonb NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT product_items_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.product_skus (
  id bigint DEFAULT nextval('product_skus_id_seq'::regclass) NOT NULL,
  product_id bigint NOT NULL,
  label text,
  options jsonb DEFAULT '[]'::jsonb NOT NULL,
  price numeric(12,2) DEFAULT 0,
  stock integer DEFAULT 0,
  discount_enabled boolean DEFAULT false NOT NULL,
  discount_price numeric(12,2) DEFAULT NULL::numeric,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT product_skus_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.product_variants (
  id bigint DEFAULT nextval('product_variants_id_seq'::regclass) NOT NULL,
  product_id bigint NOT NULL,
  name text NOT NULL,
  options jsonb DEFAULT '[]'::jsonb NOT NULL,
  sort_order integer DEFAULT 0,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT product_variants_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.profiles (
  id uuid NOT NULL,
  role text DEFAULT 'client'::text NOT NULL,
  full_name text,
  created_at timestamp with time zone DEFAULT now(),
  updated_at timestamp with time zone DEFAULT now(),
  CONSTRAINT profiles_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.raspadinha_config (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  key text NOT NULL,
  value text DEFAULT ''::text NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT raspadinha_config_pkey PRIMARY KEY (id),
  CONSTRAINT raspadinha_config_key_key UNIQUE (key)
);

CREATE TABLE IF NOT EXISTS public.raspadinha_grants (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  client_id uuid NOT NULL,
  quantity integer DEFAULT 1 NOT NULL,
  used integer DEFAULT 0 NOT NULL,
  granted_by text,
  created_at timestamp with time zone DEFAULT now(),
  prize_id uuid,
  status text DEFAULT 'active'::text,
  CONSTRAINT raspadinha_grants_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.raspadinha_plays (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  client_id uuid NOT NULL,
  prize_label text,
  won boolean DEFAULT false NOT NULL,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT raspadinha_plays_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.raspadinha_prizes (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  label text NOT NULL,
  image_url text DEFAULT ''::text NOT NULL,
  probability_weight numeric(5,2) DEFAULT 10.00 NOT NULL,
  active boolean DEFAULT true NOT NULL,
  sort_order integer DEFAULT 0 NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL,
  probability numeric DEFAULT 0,
  CONSTRAINT raspadinha_prizes_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.solicitacoes_credito (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  nome text NOT NULL,
  telefone text,
  respostas jsonb DEFAULT '[]'::jsonb NOT NULL,
  total_sim integer DEFAULT 0 NOT NULL,
  status text DEFAULT 'pendente'::text NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  cpf text,
  limite numeric(12,2),
  CONSTRAINT solicitacoes_credito_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.solicitacoes_parceiro (
  id bigint DEFAULT nextval('solicitacoes_parceiro_id_seq'::regclass) NOT NULL,
  name text NOT NULL,
  email text NOT NULL,
  phone text DEFAULT ''::text,
  company text NOT NULL,
  category text DEFAULT 'Outros'::text NOT NULL,
  message text DEFAULT ''::text,
  status text DEFAULT 'pendente'::text,
  created_at timestamp with time zone DEFAULT now(),
  updated_at timestamp with time zone DEFAULT now(),
  CONSTRAINT solicitacoes_parceiro_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.whatsapp_mensagens (
  id bigint DEFAULT nextval('whatsapp_mensagens_id_seq'::regclass) NOT NULL,
  client_id uuid,
  parcela_id uuid,
  cliente_nome text NOT NULL,
  whatsapp text NOT NULL,
  mensagem text NOT NULL,
  status text DEFAULT 'enviado'::text,
  erro text,
  enviado_em timestamp with time zone DEFAULT now(),
  tipo text DEFAULT 'manual'::text,
  CONSTRAINT whatsapp_mensagens_pkey PRIMARY KEY (id)
);

COMMIT;

-- Foreign key constraints

BEGIN;

ALTER TABLE ONLY public.carnes ADD CONSTRAINT carnes_client_id_fkey FOREIGN KEY (client_id) REFERENCES clients(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.entregas ADD CONSTRAINT entregas_carne_id_fkey FOREIGN KEY (carne_id) REFERENCES carnes(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.entregas ADD CONSTRAINT entregas_client_id_fkey FOREIGN KEY (client_id) REFERENCES clients(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.historico_credito ADD CONSTRAINT historico_credito_client_id_fkey FOREIGN KEY (client_id) REFERENCES clients(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.historico_credito ADD CONSTRAINT historico_credito_parcela_id_fkey FOREIGN KEY (parcela_id) REFERENCES parcelas(id);

ALTER TABLE ONLY public.historico_vencimento ADD CONSTRAINT historico_vencimento_parcela_id_fkey FOREIGN KEY (parcela_id) REFERENCES parcelas(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.observacoes ADD CONSTRAINT observacoes_parcela_id_fkey FOREIGN KEY (parcela_id) REFERENCES parcelas(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.order_items ADD CONSTRAINT order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES order_headers(id);

ALTER TABLE ONLY public.parcelas ADD CONSTRAINT parcelas_carne_id_fkey FOREIGN KEY (carne_id) REFERENCES carnes(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.product_custom_values ADD CONSTRAINT product_custom_values_field_id_fkey FOREIGN KEY (field_id) REFERENCES product_custom_fields(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.product_custom_values ADD CONSTRAINT product_custom_values_product_id_fkey FOREIGN KEY (product_id) REFERENCES product_items(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.product_items ADD CONSTRAINT product_items_category_id_fkey FOREIGN KEY (category_id) REFERENCES product_categories(id);

ALTER TABLE ONLY public.product_skus ADD CONSTRAINT product_skus_product_id_fkey FOREIGN KEY (product_id) REFERENCES product_items(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.product_variants ADD CONSTRAINT product_variants_product_id_fkey FOREIGN KEY (product_id) REFERENCES product_items(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.profiles ADD CONSTRAINT profiles_id_fkey FOREIGN KEY (id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.raspadinha_grants ADD CONSTRAINT raspadinha_grants_client_id_fkey FOREIGN KEY (client_id) REFERENCES clients(id) ON DELETE CASCADE;

-- Indexes

CREATE INDEX IF NOT EXISTS idx_carnes_client_created ON public.carnes USING btree (client_id, created_at DESC);

CREATE INDEX IF NOT EXISTS idx_carnes_client_id ON public.carnes USING btree (client_id);

CREATE INDEX IF NOT EXISTS idx_carnes_status ON public.carnes USING btree (status);

CREATE INDEX IF NOT EXISTS idx_clients_carne_id ON public.clients USING btree (carne_id);

CREATE INDEX IF NOT EXISTS idx_clients_cpf ON public.clients USING btree (cpf);

CREATE UNIQUE INDEX IF NOT EXISTS idx_clients_cpf_unique ON public.clients USING btree (cpf) WHERE ((cpf IS NOT NULL) AND (cpf <> ''::text));

CREATE INDEX IF NOT EXISTS idx_clients_status ON public.clients USING btree (status);

CREATE INDEX IF NOT EXISTS idx_entregas_carne_id ON public.entregas USING btree (carne_id);

CREATE INDEX IF NOT EXISTS idx_entregas_client_id ON public.entregas USING btree (client_id);

CREATE INDEX IF NOT EXISTS idx_entregas_confirmation_token ON public.entregas USING btree (confirmation_token);

CREATE INDEX IF NOT EXISTS idx_entregas_status ON public.entregas USING btree (status);

CREATE INDEX IF NOT EXISTS idx_order_headers_created_at ON public.order_headers USING btree (created_at DESC);

CREATE INDEX IF NOT EXISTS idx_order_headers_customer_id ON public.order_headers USING btree (customer_id) WHERE (customer_id IS NOT NULL);

CREATE INDEX IF NOT EXISTS idx_order_headers_status ON public.order_headers USING btree (status);

CREATE INDEX IF NOT EXISTS idx_order_items_order_id ON public.order_items USING btree (order_id);

CREATE INDEX IF NOT EXISTS idx_parcelas_carne_id ON public.parcelas USING btree (carne_id);

CREATE INDEX IF NOT EXISTS idx_parcelas_carne_numero ON public.parcelas USING btree (carne_id, numero);

CREATE INDEX IF NOT EXISTS idx_parcelas_status ON public.parcelas USING btree (status);

CREATE INDEX IF NOT EXISTS idx_product_custom_values_field ON public.product_custom_values USING btree (field_id);

CREATE INDEX IF NOT EXISTS idx_product_custom_values_product ON public.product_custom_values USING btree (product_id);

CREATE INDEX IF NOT EXISTS idx_product_items_category ON public.product_items USING btree (category_id);

CREATE INDEX IF NOT EXISTS idx_product_items_status ON public.product_items USING btree (status);

CREATE INDEX IF NOT EXISTS idx_product_skus_product ON public.product_skus USING btree (product_id);

CREATE INDEX IF NOT EXISTS idx_product_variants_product ON public.product_variants USING btree (product_id);

COMMIT;

