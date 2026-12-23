create table orders (
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users,
  code text not null,
  amount int not null,
  utr text not null unique,
  status text not null default 'pending'
);
create table downloads (
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users,
  code text not null,
  at timestamptz not null default now()
);
alter table orders enable row level security;
alter table downloads enable row level security;
create policy "read own orders" on orders for select using (user_id = auth.uid());
create policy "add pending order" on orders for insert with check (user_id = auth.uid() and status = 'pending');
create policy "read own downloads" on downloads for select using (user_id = auth.uid());
create policy "add own download" on downloads for insert with check (user_id = auth.uid());

insert into storage.buckets (id, name, public) values ('pdfs', 'pdfs', false);
create policy "paid students only" on storage.objects for select using (
  bucket_id = 'pdfs' and exists (
    select 1 from public.orders o
    where o.user_id = auth.uid() and o.status = 'approved' and storage.objects.name = o.code || '.pdf'
  )
);
