# PES Ligi

Arkadaşlarla PlayStation futbol akşamları için lig sitesi. Herkesin eşit maç yaptığı ve eşlerin dönüşümlü değiştiği fikstürü çıkarır, yönetici skorları girer, haftalık ve genel puan durumu, tarihçe ve analiz sayfası vardır.

- Site: GitHub Pages (ücretsiz, statik)
- Veri ve yönetici girişi: Supabase (ücretsiz plan)
- Herkes giriş yapmadan okur; skor yalnızca `admins` tablosundaki hesapla yazılır (Row Level Security).

## Kurulum

1. supabase.com'da ücretsiz bir proje aç.
2. SQL Editor'de `supabase/schema.sql` dosyasının tamamını çalıştır.
3. Authentication > Users > Add user ile kendi e-posta ve şifreni ekle ("Auto confirm" açık olsun).
4. `schema.sql` dosyasının sonundaki `insert into public.admins ...` satırını kendi e-postanla çalıştır.
5. İstersen Authentication > Sign In / Providers'ta yeni kayıtları kapat. Kapatmasan da başkaları yalnızca okuyabilir.
6. Project Settings > API'den "Project URL" ve "anon public" anahtarını `config.js` dosyasına yaz. `service_role` / secret anahtarını asla yazma.
7. Repo Settings > Pages: "Deploy from a branch", `main` ve `/ (root)`.

Site adresi: `https://<kullanıcı-adı>.github.io/PES-Ligi/`

## Puanlama

Galibiyet 3, beraberlik 1, mağlubiyet 0. Sıralama: puan, averaj, atılan gol. 2v2 maçlarda takımın skoru iki oyuncuya da yazılır.

`vendor/supabase.js`: supabase-js (MIT lisansı, `vendor/supabase-LICENSE`).
