-- Cole tudo isto no Supabase: SQL Editor > New query > Run.
-- Uma tabela guarda fichas, treinos, cardios, pesos e metas. Cada linha pertence a um usuário.
create table if not exists public.items (
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  kind       text not null,
  id         text not null,
  data       jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, kind, id)
);

alter table public.items enable row level security;

-- Cada pessoa só enxerga, cria, altera e apaga as próprias linhas.
drop policy if exists "own items" on public.items;
create policy "own items" on public.items
  for all to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));
