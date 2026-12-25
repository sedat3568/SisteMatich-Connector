# Yapılandırma (LAB)
- hostname: SisteMatich yönetiminden tahsis edilen sm- ile başlayan tek seviyeli sistematich alan adı (ör. sm-v2-test.sistematich.com; bu adresin DNS ve tünel yapılandırması önce tamamlanmalıdır).
- tunnel_token: yalnızca bu test tüneline ait bağlantı kimlik bilgisi. Merkezi API token değildir.
- Yerel TLS portu: 8443. Sertifika ve anahtarlar eklentinin kalıcı /data alanında saklanır; güvenli yedek alın.

## İlk kurulum
Bu paket tünel veya DNS kaydı oluşturmaz. İlk aşamada merkezi yöneticinin özel test tünelini hazırlaması gerekir. HTTP-01 isteği tünel üzerinden 127.0.0.1:8080'e gider; bu port hosta açılmaz. Normal uzak erişim ilk aşamada kapalı kalabilir. Sertifika doğrulandıktan sonra yetkili yönetici HTTPS origin yönlendirmesini etkinleştirir. TLS doğrulaması devre dışı bırakılmamalıdır.

Mevcut SisteMatich / Nginx kurulumunu durdurmayın. Test bitene kadar otomatik başlatmayı kapalı tutun. İnternet kesilirse mevcut geçerli sertifikayla yerel hizmeti korumak hedeflenir; henüz fiziksel test beklenmektedir.

Bu pilot paket Caddy (Apache-2.0) ve cloudflared (Apache-2.0) bileşenlerini çalıştırır. Bu bileşenlerin kaynakları ve lisansları: https://github.com/caddyserver/caddy ve https://github.com/cloudflare/cloudflared .
