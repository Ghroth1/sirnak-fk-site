# Şırnak Belediyesi 73 Spor Kulübü — Resmi Web Sitesi

Şırnak Belediyesi 73 Spor Kulübü'nün resmi web sitesi. Tek sayfalık, hafif ve Supabase ile bütünleşik bir sitedir: haberler, duyurular, maç merkezi, yönetim, tarihçe ve fotoğraf galerisi.

## İçindekiler

- [Genel Bakış](#genel-bakış)
- [Proje Yapısı](#proje-yapısı)
- [Kurulum / Çalıştırma](#kurulum--çalıştırma)
- [Supabase Kurulumu](#supabase-kurulumu)
- [Yönetici Girişi](#yönetici-girişi)
- [Deploy](#deploy)
- [Teknoloji](#teknoloji)

## Genel Bakış

Site yalın bir HTML/CSS/JS yapısına dayanır; ayrı bir build adımı veya framework gerektirmez. İçerik, tarayıcıda `localStorage` ile çalışır ve arka planda Supabase tablolarına eşitlenir (veritabanı hazır olduğunda). Böylece Supabase kurulu olmasa bile site tam işlevsel çalışır.

Öne çıkan özellikler:

- **Haberler** ve **Duyurular** bölümleriyle güncel içerik
- **Maç Merkezi** ve **Son Dakika** bantı
- **Yönetim Kurulu** ve **Tarihçe** bölümleri
- **Fotoğraf Galerisi** ve ışık kutusu görünümü
- **Yönetici Paneli**: haber/yönetim/galeri yönetimi
- Yönetici girişi **Supabase Auth** (e-posta + şifre) ile

## Proje Yapısı

| Dosya / Klasör | Açıklama |
|---|---|
| `index.html` | Deploy edilen tek sayfa (en güncel sürüm) |
| `soft_design_live.html` | Supabase entegrasyonlu kaynak kopyası (`index.html` ile birebir aynı tutulur) |
| `soft_design.html` | Orijinal, entegrasyonsuz tasarım sürümü (değiştirmeyin) |
| `index_alternate.html` | Alternatif masaüstü sürümü (yedek) |
| `supabase/schema.sql` | Supabase tablo şeması + RLS + realtime |
| `supabase/storage.sql` | Çöp/bucket kurulumu |
| `supabase/config.js` | Supabase URL ve anahtar yapılandırması |
| `assets/` | Görseller, logo ve statik dosyalar |

> **Not:** `index.html` ve `soft_design_live.html` her zaman birebir aynı tutulmalıdır. `soft_design_live.html`, `index.html`'in deploy edilemez kaynak kopyasıdır.

## Kurulum / Çalıştırma

İndirme kopyanızı herhangi bir statik sunucuda veya doğrudan tarayıcıda açabilirsiniz:

```bash
# Python ile hızlı yerel sunucu (isteğe bağlı)
python -m http.server 8080
# Tarayıcıda http://localhost:8080 açın
```

Hızlı bir deneme için `index.html`'i çift tıklayarak da açabilirsiniz.

## Supabase Kurulumu

Veritabanı entegrasyonunu etkinleştirmek için:

1. [Supabase](https://supabase.com/) projenizi oluşturun.
2. **SQL Editor** bölümüne gidin ve sırasıyla şu dosyaları çalıştırın:
   - `supabase/schema.sql` — tablolar, RLS ve realtime
   - `supabase/storage.sql` — görsel yükleme için bucket
3. Proje **Settings → API** bölümünden URL ve anonim anahtarı `supabase/config.js` içine (ya da `index.html` içindeki sabitlere) yazın.
4. Tablolar boşken, site ilk açılışta kendi içindeki varsayılan verilerle doldurur (`seedIfEmpty`). Mevcut veriler asla üzerine yazılmaz.

Kullanılan tablolar: `news`, `announcements`, `management`, `team`, `ticker`, `tarihce`, `photos`.

## Yönetici Girişi

1. Supabase **Authentication → Users → Add user** ile bir yönetici e-posta + şifresi oluşturun.
2. Sitede **Yönetici Girişi** bağlantısına tıklayın.
3. Oluşturduğunuz e-posta ve şifreyle giriş yapın.

Giriş, Supabase Auth ile doğrulanır; yönetici paneli oturum açtıktan sonra kullanılabilir.

## Deploy

Site, statik olduğundan Netlify Drop, GitHub Pages, Vercel vb. herhangi bir statik barındırıcıya bırakılabilir.

**Netlify Drop ile:**

```text
1. netlify-drop/ klasöründe güncel index.html + assets/ + supabase/ bulunur.
2. https://app.netlify.com/drop adresine tüm klasörü sürükleyip bırakın.
3. Netlify size canlı bir bağlantı verir.
```

> Netlify Drop her sürüklemede yeni bir site oluşturur. Aynı siteyi güncellemek için Netlify Dashboard üzerinden **Deploys** kullanmak gerekir.

## Teknoloji

- **HTML / CSS / JavaScript** — framework'süz, tek dosya
- **Supabase** — PostgreSQL veritabanı, Auth ve Storage
- **Netlify** — statik dağıtım

## Lisans

Bu repo özel/özel kullanım içindir; kulüp dışı kullanım için izin gerekir.
