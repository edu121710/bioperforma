# 🧬 BioPerforma · Guía de despliegue completa

## Archivos de la plataforma

| Archivo | Descripción |
|---------|-------------|
| `setup.sql` | SQL para configurar Supabase |
| `index.html` | Galería pública para alumnos |
| `admin.html` | Panel de administración (tú) |

---

## PASO 1 — Crear proyecto en Supabase

1. Ve a https://supabase.com y crea una cuenta gratuita
2. Haz clic en **"New project"**
3. Ponle nombre: `bioperforma`
4. Elige una contraseña segura para la base de datos
5. Región: **South America (São Paulo)** → más rápido desde Chile
6. Espera ~2 minutos a que el proyecto esté listo

---

## PASO 2 — Ejecutar el SQL de configuración

1. En tu proyecto Supabase, ve a **SQL Editor** (ícono de base de datos)
2. Haz clic en **"New query"**
3. Copia y pega todo el contenido de `setup.sql`
4. Haz clic en **"Run"** (▶)
5. Deberías ver: `Success. No rows returned`

---

## PASO 3 — Crear tu usuario administrador

1. En Supabase, ve a **Authentication → Users**
2. Haz clic en **"Add user" → "Create new user"**
3. Email: `educorrea11@gmail.com`
4. Password: elige una contraseña segura (la usarás para entrar al admin)
5. Marca ✅ **"Auto Confirm User"**
6. Haz clic en **"Create User"**

---

## PASO 4 — Obtener tus credenciales

1. Ve a **Project Settings → API**
2. Copia estos dos valores:
   - **Project URL** → algo como `https://abcdefgh.supabase.co`
   - **anon public key** → una clave larga que empieza con `eyJ...`

---

## PASO 5 — Configurar los archivos HTML

Abre `index.html` y `admin.html` con cualquier editor de texto (Notepad, VS Code, etc.)

En **ambos archivos**, busca estas líneas al inicio y reemplaza:

```javascript
const SUPABASE_URL      = 'TU_SUPABASE_URL';        // ← pega tu Project URL
const SUPABASE_ANON_KEY = 'TU_SUPABASE_ANON_KEY';   // ← pega tu anon public key
```

Guarda ambos archivos.

---

## PASO 6 — Subir a GitHub Pages

1. Ve a https://github.com y crea una cuenta si no tienes
2. Crea un repositorio nuevo:
   - Nombre: `bioperforma`
   - Visibilidad: **Public**
   - Haz clic en **"Create repository"**
3. En la página del repositorio, haz clic en **"uploading an existing file"**
4. Arrastra los 3 archivos: `index.html`, `admin.html`, `setup.sql`
5. Haz clic en **"Commit changes"**
6. Ve a **Settings → Pages**
7. En "Branch" selecciona **main** → **/(root)** → **Save**
8. Espera ~1 minuto

Tu plataforma estará en:
```
https://TU-USUARIO-GITHUB.github.io/bioperforma/
```

---

## PASO 7 — Probar todo

1. Abre `https://TU-USUARIO.github.io/bioperforma/` → galería vacía ✓
2. Abre `https://TU-USUARIO.github.io/bioperforma/admin.html`
3. Ingresa con `educorrea11@gmail.com` y tu contraseña
4. Sube `deficit_tiroides_v2.html` como primer artefacto:
   - Título: "Déficit Calórico → Tiroides → Metabolismo Lento"
   - Categoría: Endocrinología
5. Vuelve a la galería → deberías ver tu primer artefacto ✓

---

## Links que compartirás con tus alumnos

| Qué | Link |
|-----|------|
| Galería principal | `https://TU-USUARIO.github.io/bioperforma/` |
| Artefacto directo | Link que aparece al hacer clic en la card |
| Admin (solo tú) | `https://TU-USUARIO.github.io/bioperforma/admin.html` |

---

## ¿Problemas frecuentes?

**"Error de conexión" en la galería**
→ Revisa que pegaste bien SUPABASE_URL y SUPABASE_ANON_KEY en los HTML

**No puedo hacer login en admin**
→ Verifica que creaste el usuario con "Auto Confirm User" marcado

**El archivo HTML no se muestra correctamente**
→ En Supabase Storage, verifica que el bucket `artefactos-html` existe y es público
