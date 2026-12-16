# Repaso de chino 每天学一点

Web para repasar chino cada día: tonos (también con micrófono), sonidos, pinyin, números, fechas, frases, gramática, tarjetas y traducción a mano.

## Publicar en GitHub Pages
Settings → Pages → Build and deployment → "Deploy from a branch" → rama `main`, carpeta `/ (root)`.
La web queda en `https://juliaisasti.github.io/repaso-chino/`.

## Usuarios con Supabase (enlace mágico por correo)
1. Crea una cuenta y un proyecto en https://supabase.com (plan gratuito).
2. SQL Editor → New query → pega `supabase.sql` → Run.
3. Authentication → URL Configuration:
   - Site URL: `https://juliaisasti.github.io/repaso-chino/`
   - Redirect URLs: añade `https://juliaisasti.github.io/repaso-chino/`
4. Authentication → Sign In / Providers → Email: deja activado "Email" (el enlace mágico va incluido).
5. Project Settings → API: copia la "Project URL" y la clave "anon public" y pégalas en `config.js`.
6. El correo que trae Supabase de serie tiene un límite bajo de envíos por hora. Para toda la clase,
   conecta un SMTP propio (por ejemplo Resend, que tiene plan gratuito) en Authentication → Emails → SMTP Settings.

Sin `config.js` rellenado, la web funciona igual y guarda el progreso solo en el navegador.

## Créditos de fotos
Fotos de Wikimedia Commons con licencia libre; el autor aparece sobre cada foto.
