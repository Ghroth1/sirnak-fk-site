-- ============================================================
-- Şırnak Belediyesi 73 Spor Kulübü — Storage Bucket Kurulumu
-- Fotoğrafları depolamak için "clubphotos" adında public bucket.
-- SQL Editor'e ikinci olarak yapıştırın.
-- ============================================================

-- Bucket oluştur (public okuma: herkes fotoğraf görüntüleyebilir)
insert into storage.buckets (id, name, public)
values ('clubphotos', 'clubphotos', true)
on conflict (id) do nothing;

-- Yazma: sadece giriş yapmış admin yükleyebilir
create policy "admin upload clubphotos"
on storage.objects
for insert
to authenticated
with check (bucket_id = 'clubphotos');

-- Güncelleme/silme: sadece admin
create policy "admin update clubphotos"
on storage.objects
for update
to authenticated
using (bucket_id = 'clubphotos');

create policy "admin delete clubphotos"
on storage.objects
for delete
to authenticated
using (bucket_id = 'clubphotos');

-- Okuma: herkes (anon) okuyabilir
create policy "public read clubphotos"
on storage.objects
for select
using (bucket_id = 'clubphotos');
