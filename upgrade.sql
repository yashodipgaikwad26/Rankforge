-- run once, after setup.sql
create table admins (user_id uuid primary key references auth.users);
alter table admins enable row level security;
create policy "see own admin row" on admins for select using (user_id = auth.uid());

create table posts (
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users,
  kind text not null check (kind in ('vote','doubt','paper')),
  subject text not null,
  body text not null,
  at timestamptz not null default now()
);
create unique index one_vote on posts (user_id, subject) where kind = 'vote';
alter table posts enable row level security;
create policy "read posts" on posts for select to authenticated using (true);
create policy "add own post" on posts for insert with check (user_id = auth.uid());

create policy "admin reads orders" on orders for select using (exists (select 1 from admins a where a.user_id = auth.uid()));
create policy "admin adds orders" on orders for insert with check (exists (select 1 from admins a where a.user_id = auth.uid()));
create policy "admin approves" on orders for update using (exists (select 1 from admins a where a.user_id = auth.uid()));

insert into storage.buckets (id, name, public) values ('papers', 'papers', false);
create policy "upload own paper" on storage.objects for insert to authenticated
  with check (bucket_id = 'papers' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "admin manages files" on storage.objects for all
  using (bucket_id in ('pdfs','papers') and exists (select 1 from public.admins a where a.user_id = auth.uid()))
  with check (bucket_id in ('pdfs','papers') and exists (select 1 from public.admins a where a.user_id = auth.uid()));
