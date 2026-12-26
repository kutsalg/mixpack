MixPack Muhasebe - Surum 1.0.0
===============================

NEDIR
Cevrimdisi (internet gerektirmeyen) Windows masaustu programi: stok, musteri/tedarikci cari hesaplari, satis ve alis faturalari (Almanya KDV kurallarina uygun A4 fatura), tahsilat/odeme, kasa, banka, gider, raporlar.
Yillik ayri veri dosyasi (mixpack_YYYY.db), SQLite ile saklanir.

SISTEM GEREKSINIMI
Windows 10 veya 11 (64 bit). Internet, ek kurulum, yonetici yetkisi gerekmez. Program tek dosyadir (MixPack.exe).
Programi yazilabilir bir klasore koyun (ornek: C:\MixPack). "Program Files" altina koymayin.

SURUM 1.0.0 OZELLIKLERI
- Satis ve alis faturalari; fatura numarasi YY-AA-NN (aylik sifirlanir), tekrar kullanilmaz; fatura silinmez, iptal edilir; duzeltme ve kopyalama.
- KDV hariç (net) fiyat girisi, satir basina KDV %7 / %19 / %0; faturada her KDV orani icin ayri net ve KDV tutari (Rechnung sablonu, par. 14 UStG alanlari).
- Cari hesaplar, hesap ekstresi, kismi tahsilat, odeme, tahsilat iptali.
- Stok: ortalama maliyet, kritik stok, hareketler, tarih itibariyla stok, donem stok raporu.
- Kasa, banka (isletme ici takip), giderler.
- Raporlar: ozet ve kar, urun, musteri, satis dagilimi, yil karsilastirma, islem gecmisi; Excel/CSV.
- Musteri/tedarikci kartlarinda e-fatura hazirlik alanlari (adres, e-posta, USt-IdNr., IBAN, alici referansi...) ve eksik alan takibi.
- Odeme QR kodu (EPC-QR / GiroCode): odenmemis faturalara; SEPA IBAN ve BIC kontrolu; Verwendungszweck "Rechnung <no>".
- Otomatik yedek (kapanirken, veri degismisse; son N yedek), elle yedek, yedekten geri yukleme, yeni yil acma ve devir.
- Hizli arama, renkli arayuz, logo/simge.

BILINEN SINIRLAMALAR
- e-Fatura (XRechnung/ZUGFeRD) XML cikisi YOKTUR. Ciro 800.000 EUR altindaki isletmeler icin 1 Ocak 2028'e kadar kagit/PDF fatura gecerlidir; XML disa aktarma sonraki surumde eklenecektir. Alanlar hazirdir.
- Ters vergilendirme (reverse charge), vergi muafiyeti metinleri, Kleinunternehmer (par. 19) fatura metni, farkli teslim tarihi YOKTUR.
- Tahsilat, belirli bir faturaya degil cari bakiyeye islenir (faturalar uzerinde "kalan tutar" takibi yoktur).
- Tek kullanicili tasarim; ayni veri klasorunu iki bilgisayardan ayni anda kullanmayin (bulut senkronizasyonu veritabanini bozabilir; yedek klasoru bulutta olabilir, veri klasoru olmamali).
- Fatura yazdirma tarayici uzerinden yapilir (Ctrl+P / PDF olarak kaydet).

DOGRULAMA OZETI (gelistirme sirasinda)
- Kendi kendini sinama: 100+ cekirdek denetimi (fatura, KDV, cari, stok, rapor, yedek, e-fatura alanlari, QR) ve tum pencere/form denetimi; derleme betigi basarisiz olursa surum paketi olusturmaz.
- Bellek denetimi (ASAN/UBSAN) temiz.
- Odeme QR kodu: bagimsiz QR cozucusuyle 2000 rastgele kod, 13 surum, 8 maske okundu; IBAN denetimi 41 SEPA ulkesi ile sinandi; gercek banka uygulamasinda alici/IBAN/tutar/aciklama dogrulandi.

GUNCELLEME
Yeni surumde yalnizca MixPack.exe dosyasini degistirin; mixpack_*.db dosyalarina dokunmayin. Veritabani sablonu ilk acilista otomatik guncellenir. Guncellemeden once mutlaka yedek alin.

HUKUKI UYARI
Program hukuki veya vergi danismanligi degildir. Fatura sablonunu ve ayarlarinizi vergi danismaniniza (Steuerberater) kontrol ettirin.
