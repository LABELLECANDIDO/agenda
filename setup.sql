-- Cole tudo isto no Supabase > SQL Editor > New query > Run
create table if not exists public.itens (
  id text primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
grant select, insert, update, delete on public.itens to authenticated;
alter table public.itens enable row level security;
create policy "ver os meus" on public.itens for select using (user_id = auth.uid());
create policy "criar os meus" on public.itens for insert with check (user_id = auth.uid());
create policy "editar os meus" on public.itens for update using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "apagar os meus" on public.itens for delete using (user_id = auth.uid());
alter publication supabase_realtime add table public.itens;

-- Calendário do iPhone: arquivos .ics temporários, cada pessoa só na própria pasta
insert into storage.buckets (id, name, public) values ('ics', 'ics', false) on conflict (id) do nothing;
create policy "ics criar" on storage.objects for insert to authenticated with check (bucket_id = 'ics' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "ics ler" on storage.objects for select to authenticated using (bucket_id = 'ics' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "ics atualizar" on storage.objects for update to authenticated using (bucket_id = 'ics' and (storage.foldername(name))[1] = auth.uid()::text);
