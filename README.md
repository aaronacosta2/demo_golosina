# Golosinas Express — Catálogo con stock real

## 1) Crear base de datos (Supabase)
1. Creá una cuenta en https://supabase.com y un proyecto nuevo.
2. En el proyecto, abrí **SQL Editor** y ejecutá el contenido de `supabase.sql`.
3. En **Project Settings → API**, copiá:
   - `Project URL` (SUPABASE_URL)
   - `service_role` key (SUPABASE_SERVICE_KEY)  ⚠️ secreta, solo backend

## 2) Configurar variables de entorno
Local: creá un archivo `.env` (no se sube a git) con:
```
SUPABASE_URL=https://xxxx.supabase.co
SUPABASE_SERVICE_KEY=eyJ...
```
En Render: agregá las mismas variables en el servicio (Environment).

## 3) Correr local
```
npm install
npm start
```
Abrí http://localhost:3000

## 4) Deploy en Render
1. Subí el repo a GitHub.
2. En Render: New → Web Service → conectá el repo.
3. Render detecta `render.yaml` (build: npm install, start: npm start).
4. Agregá las env vars SUPABASE_URL y SUPABASE_SERVICE_KEY.
5. Deploy.

## Notas
- El stock se descuenta al enviar un pedido por WhatsApp (checkout).
- Las fotos van en `public/productos/` (o `productos/` servido por Express). En este proyecto el frontend está en `public/` y las imágenes se buscan en `productos/<id>.jpg`. Colocá la carpeta `productos/` dentro de `public/` para que se sirvan.
- Para cambiar stock manualmente, editá la tabla `productos` en Supabase.