create table if not exists public.projects (
  id uuid default gen_random_uuid() primary key,
  cat text not null default 'web',
  img text not null default '',
  url text not null default '',
  title_ar text not null,
  title_en text not null,
  desc_ar text not null default '',
  desc_en text not null default '',
  sort_order int not null default 0,
  created_at timestamptz not null default now()
);

alter table public.projects enable row level security;

create policy "Public read projects"
on public.projects for select using (true);

create policy "Auth insert projects"
on public.projects for insert to authenticated with check (true);

create policy "Auth update projects"
on public.projects for update to authenticated using (true) with check (true);

create policy "Auth delete projects"
on public.projects for delete to authenticated using (true);

insert into public.projects (cat, img, url, title_ar, title_en, desc_ar, desc_en, sort_order) values
('web','radwan-abouhelb-law.jpg','https://radwan-abouhelb-law.vercel.app/','موقع المحامي رضوان أبوهلب','Radwan Abouhelb Law Website','موقع تعريفي لمكتب المحامي رضوان أبوهلب منشور على Vercel.','Live website for Lawyer Radwan Abouhelb hosted on Vercel.',1),
('web','saeed-daghim-lawyer.jpg','https://saeed-daghim-lawyer-pearl.vercel.app/','موقع المحامي سعيد دغيم','Saeed Daghim Law Website','موقع تعريفي لمكتب المحامي سعيد دغيم منشور على Vercel.','Live website for Lawyer Saeed Daghim hosted on Vercel.',2),
('web','learn-kids.jpg','https://learn-kids.vercel.app/','منصة تعليم الأطفال (Learn Kids)','Learn Kids Platform','موقع تعليمي تفاعلي للأطفال منشور على Vercel.','Live interactive educational platform for kids on Vercel.',3),
('web','alsaidi-store.jpg','https://alsaidi-store.vercel.app/','متجر الصعيدي (Alsaidi Store)','Alsaidi Store','متجر إلكتروني منشور ومباشر على Vercel.','Live e-commerce storefront hosted on Vercel.',4),
('ai','saeidy-ai-v2.jpg','https://saeidy-ai-v2.vercel.app/','الصعيدي للذكاء الاصطناعي (Saeidy AI v2)','Saeidy AI v2','تطبيق ذكاء اصطناعي منشور على Vercel.','Live AI web application hosted on Vercel.',5),
('web','alsaidi-store-ready.jpg','https://alsaidi-store-ready.vercel.app/','متجر الصعيدي الجاهز (Store Ready)','Alsaidi Store Ready','نسخة متجر إلكتروني جاهزة للإطلاق على Vercel.','Ready-to-launch e-commerce store hosted on Vercel.',6),
('web','feraoun-tech.jpg','https://feraoun-tech.vercel.app/','فرعون تك (Feraoun Tech)','Feraoun Tech','موقع تقني منشور ومباشر على Vercel.','Live technology website hosted on Vercel.',7),
('web','makanak-pro.jpg','https://mohameddandarawy679-png.github.io/makanak-pro/','مطعم مكانك (Makanak Pro)','Makanak Restaurant (Makanak Pro)','موقع مطعم أكل بيتي ومشويات مصرية مع سلة وطلب مباشر، منشور على GitHub Pages.','Live Egyptian restaurant & food ordering website hosted on GitHub Pages.',8),
('web','lumina-store.jpg','https://lumina-store-nine.vercel.app/','متجر لومينا (Lumina Store)','Lumina Store','متجر إلكتروني منشور ومباشر على Vercel.','Live e-commerce storefront hosted on Vercel.',9);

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
