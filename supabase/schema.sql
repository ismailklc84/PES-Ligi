-- PES Ligi veritabanı. Supabase panelinde SQL Editor'e yapıştırıp bir kez çalıştır.

create table if not exists public.docs (
  col text not null check (col in ('players','sessions','matches')),
  id text not null check (char_length(id) between 1 and 80),
  data jsonb not null check (jsonb_typeof(data) = 'object' and pg_column_size(data) < 20000),
  updated_at timestamptz not null default now(),
  primary key (col, id)
);

create table if not exists public.admins (
  user_id uuid primary key references auth.users(id) on delete cascade
);

alter table public.docs enable row level security;
alter table public.admins enable row level security;

create or replace function public.is_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.admins where user_id = auth.uid());
$$;

create or replace function public.doc_patch(c text, i text, p jsonb) returns void
language sql security invoker set search_path = public as $$
  update public.docs set data = data || p, updated_at = now() where col = c and id = i;
$$;

drop policy if exists "herkes okur" on public.docs;
drop policy if exists "yonetici ekler" on public.docs;
drop policy if exists "yonetici gunceller" on public.docs;
drop policy if exists "yonetici siler" on public.docs;
drop policy if exists "kendi kaydi" on public.admins;

create policy "herkes okur" on public.docs for select to anon, authenticated using (true);
create policy "yonetici ekler" on public.docs for insert to authenticated with check (public.is_admin());
create policy "yonetici gunceller" on public.docs for update to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "yonetici siler" on public.docs for delete to authenticated using (public.is_admin());
create policy "kendi kaydi" on public.admins for select to authenticated using (user_id = auth.uid());

grant select on public.docs to anon, authenticated;
grant insert, update, delete on public.docs to authenticated;
revoke all on public.admins from anon;
grant select on public.admins to authenticated;
revoke execute on function public.doc_patch(text, text, jsonb) from public, anon;
grant execute on function public.doc_patch(text, text, jsonb) to authenticated;
grant execute on function public.is_admin() to anon, authenticated;

-- Canlı güncelleme (skor girildiğinde açık sayfalar kendini yeniler)
do $$ begin
  alter publication supabase_realtime add table public.docs;
exception when duplicate_object then null; when undefined_object then null;
end $$;

-- SON ADIM: Authentication > Users'ta kendi kullanıcını oluşturduktan sonra
-- aşağıdaki satırı çalıştır (kullanıcı adı fenc ise adres fenc@example.com):
-- insert into public.admins (user_id) select id from auth.users where email = 'fenc@example.com' on conflict do nothing;
