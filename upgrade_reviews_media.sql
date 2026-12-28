-- شغّل هذا الكود مرة واحدة في Supabase SQL Editor لإضافة:
-- 1) دعم رفع الصور والفيديوهات للمشاريع
-- 2) جدول التقييمات (reviews)
-- 3) جدول طلبات حجز المشاريع (bookings)
-- 4) صلاحيات مساحة التخزين (portfolio-media)

alter table public.projects
  add column if not exists media_type text not null default 'image';

create table if not exists public.reviews (
  id uuid default gen_random_uuid() primary key,
  name text not null,
  project text default '',
  rating int not null check (rating between 1 and 5),
  comment text not null,
  created_at timestamptz not null default now()
);

alter table public.reviews enable row level security;

create policy "Public read reviews"
on public.reviews for select using (true);

create policy "Public insert reviews"
on public.reviews for insert with check (true);

create policy "Auth delete reviews"
on public.reviews for delete to authenticated using (true);

create table if not exists public.bookings (
  id uuid default gen_random_uuid() primary key,
  name text not null,
  phone text not null,
  email text default '',
  project_type text not null default 'موقع تعريفي / شركة',
  budget text default '',
  timeline text default '',
  details text not null,
  status text not null default 'new',
  created_at timestamptz not null default now()
);

alter table public.bookings enable row level security;

create policy "Public insert bookings"
on public.bookings for insert with check (true);

create policy "Auth read bookings"
on public.bookings for select to authenticated using (true);

create policy "Auth update bookings"
on public.bookings for update to authenticated using (true) with check (true);

create policy "Auth delete bookings"
on public.bookings for delete to authenticated using (true);

insert into storage.buckets (id, name, public)
values ('portfolio-media', 'portfolio-media', true)
on conflict (id) do nothing;

create policy "Public read portfolio media"
on storage.objects for select using (bucket_id = 'portfolio-media');

create policy "Auth upload portfolio media"
on storage.objects for insert to authenticated with check (bucket_id = 'portfolio-media');

create policy "Auth delete portfolio media"
on storage.objects for delete to authenticated using (bucket_id = 'portfolio-media');
