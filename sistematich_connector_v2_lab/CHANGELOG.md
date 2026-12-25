# Changelog

## 2.0.1
- Mevcut panel adresi için yerel HTTPS test modu.
- local_only konumunda tünel tokeni gerekmez ve ikinci Cloudflare bağlantısı başlatılmaz.
- HTTP-01 doğrulama portu yalnızca dahili uygulama ağında erişilebilir.

## 2.0.0
- İlk V2 LAB prototipi.
- Caddy TLS / ACME ve cloudflared aynı uygulamaya entegre.
- Kalıcı sertifika deposu ve bağımsız tünel yeniden bağlanması.
- Gerçek sunucu derlemesi, TLS, WebSocket ve çevrimdışı testleri bekleniyor.
