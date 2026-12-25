# Yapılandırma (LAB)
- hostname: Mevcut panel.sistematich.com veya SisteMatich yönetiminden tahsis edilen sm- önekli müşteri alt alan adı.
- connection_mode: local_only (varsayılan): mevcut Cloudflare uygulaması çalışmaya devam eder; yalnızca yerel HTTPS hizmeti çalışır. integrated_tunnel: bağımsız müşteri tüneli için geliştirme modudur.
- tunnel_token: local_only modunda boş bırakılır; yalnızca integrated_tunnel modunda o tünelin özel bağlantı kimliği girilir. Merkezi API token değildir.
- Yerel TCP bağlantı noktası: 8443. Sertifika ve anahtarlar eklentinin kalıcı /data alanında saklanır.

## Mevcut panel adresi ile pilot test
Mevcut Cloudflare uygulamasını durdurmayın. Merkezi yöneticinin yalnızca ACME HTTP-01 yolu için mevcut tünelin en üstüne eklediği kural, bu uygulamanın dahili DNS adı ve 8080 portuna yönelmelidir. Normal panel kuralı değişmez. 8080 hosta yayınlanmaz ve normal HTTP isteklerine 404 döner. Cloudflare API kimlik bilgileri bu uygulamaya verilmez.

Geçerli sertifika alındıktan sonra yerel TLS, mobil/websocket ve internet kesintisi testleri yapılmalıdır. Müşteriye dağıtılmamalıdır. Entegre tünel moduna geçiş ancak kontrollü test ve geri dönüş planından sonra gerçekleştirilmelidir.

Bu pilot paket Caddy (Apache-2.0) ve cloudflared (Apache-2.0) bileşenlerini çalıştırır. Kaynak ve lisanslar: https://github.com/caddyserver/caddy ve https://github.com/cloudflare/cloudflared .
