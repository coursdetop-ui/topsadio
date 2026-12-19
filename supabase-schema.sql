-- À exécuter dans Supabase > SQL Editor.
-- Cette version utilise une table de synchronisation générique.
-- Activez RLS et n'autorisez l'accès qu'aux utilisateurs authentifiés.
create table if not exists public.gfs_records (
  id text primary key,
  record_type text not null check (record_type in ('students','payments','incomes','expenses','classes')),
  payload jsonb not null,
  updated_at timestamptz not null default now()
);
create table if not exists public.gfs_meta (
  id text primary key,
  payload jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.gfs_records enable row level security;
alter table public.gfs_meta enable row level security;

-- Pour une première mise en service de test uniquement, ces règles permettent
-- à tout utilisateur possédant la clé anon de lire/écrire. NE PAS les utiliser
-- pour des données financières réelles ou nominatives.
-- Créez plutôt l'authentification Supabase et des politiques liées à auth.uid().
