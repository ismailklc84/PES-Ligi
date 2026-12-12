# PES Ligi

Arkadaşlarla PlayStation futbol akşamları için lig sitesi. Herkesin eşit maç yaptığı ve eşlerin dönüşümlü değiştiği fikstürü çıkarır, yönetici skorları girer, haftalık ve genel puan durumu, tarihçe ve analiz sayfası vardır.

- Site: GitHub Pages (ücretsiz, statik)
- Veri ve yönetici girişi: Supabase (ücretsiz plan)
- Herkes giriş yapmadan okur; skor yalnızca `admins` tablosundaki hesapla yazılır (Row Level Security).

## Kurulum

1. supabase.com'da ücretsiz bir proje aç.
2. SQL Editor'de `supabase/schema.sql` dosyasının tamamını çalıştır.
3. Authentication > Users > Add user > Create new user ile yönetici kullanıcısını ekle: e-posta olarak `KULLANICIADI@example.com` (örnek `fenc@example.com`), şifre olarak kendi şifren; "Auto Confirm User" işaretli olsun. Sitede giriş yaparken yalnızca kullanıcı adını (`fenc`) yazarsın.
4. `schema.sql` dosyasının sonundaki `insert into public.admins ...` satırını bu adresle çalıştır.
5. İstersen Authentication > Sign In / Providers'ta yeni kayıtları kapat. Kapatmasan da başkaları yalnızca okuyabilir.
6. Projede üstteki **Connect** düğmesinden (ya da Settings > API Keys'ten) "Project URL" ve **Publishable key** (`sb_publishable_` ile başlar, eski adı "anon public") değerlerini `config.js` dosyasına yaz. **Secret key** (`sb_secret_`) ya da `service_role` anahtarını asla yazma.
7. Repo Settings > Pages: "Deploy from a branch", `main` ve `/ (root)`.

Site adresi: `https://<kullanıcı-adı>.github.io/PES-Ligi/`

## Puanlama

Galibiyet 3, beraberlik 1, mağlubiyet 0. Sıralama: puan, averaj, atılan gol. 2v2 maçlarda takımın skoru iki oyuncuya da yazılır.

`vendor/supabase.js`: supabase-js (MIT lisansı, `vendor/supabase-LICENSE`).
