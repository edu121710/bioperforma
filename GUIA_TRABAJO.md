# Guía de trabajo — BioPerforma

## 1. ¿Qué es BioPerforma?

Plataforma educativa web de fisiología, nutrición y rendimiento deportivo.
- Los **alumnos** entran a una galería pública y exploran artefactos interactivos
- El **profesor** (tú) sube y administra esos artefactos desde un panel privado

---

## 2. Los archivos del proyecto

| Archivo | Qué hace |
|---|---|
| `index.html` | Galería pública — lo que ven los alumnos |
| `admin.html` | Panel privado con login — donde publicas artefactos |
| `viewer.html` | Visor que abre cada artefacto en pantalla completa |
| `setup.sql` | Configuración inicial de la base de datos (ya ejecutado, no tocar) |
| `.gitignore` | Le dice a Git qué archivos NO subir a GitHub |
| `Artefactoas HTML/` | Carpeta donde guardas los artefactos educativos que creas |

---

## 3. Las conexiones — cómo todo se comunica

```
Tu PC (carpeta local)
        ↓  git push
GitHub (edu121710/bioperforma)
        ↓  automático en ~1 minuto
GitHub Pages → sitio web público
        
Tu PC / Panel admin
        ↓  subida manual desde admin.html
Supabase Storage → guarda el archivo HTML del artefacto
Supabase Database → guarda título, categoría, descripción, URL
        ↓
index.html lee Supabase y muestra la galería
```

**Resumen:** Git maneja los archivos del sitio. Supabase maneja el catálogo de artefactos.

---

## 4. Links importantes

| Qué | URL |
|---|---|
| Galería alumnos | https://edu121710.github.io/bioperforma/ |
| Panel admin | https://edu121710.github.io/bioperforma/admin.html |
| Base de datos | https://supabase.com (proyecto: bioperforma) |
| Repositorio | https://github.com/edu121710/bioperforma |

---

## 5. Flujo A — Actualizar el sitio web (index, admin o viewer)

Cuando editas cualquier archivo HTML del sitio:

```bash
# 1. Abre Git Bash en la carpeta BioPerforma (clic derecho → Git Bash Here)

# 2. Pega esto (clic derecho → Paste en Git Bash):
git add . && git commit -m "describe qué cambiaste" && git push

# 3. Espera ~1 minuto → el cambio está en vivo
```

---

## 6. Flujo B — Crear y publicar un nuevo artefacto educativo

### Paso 1 — Crear el artefacto
- Crea el archivo HTML interactivo (con Claude o manualmente)
- Guárdalo en la carpeta `Artefactoas HTML/`
- Nombre sugerido: `nombre_del_tema_v1.html`

### Paso 2 — Subir a GitHub
```bash
git add . && git commit -m "nuevo artefacto: nombre del tema" && git push
```

### Paso 3 — Publicarlo en la plataforma
1. Ve a https://edu121710.github.io/bioperforma/admin.html
2. Inicia sesión con `educorrea11@gmail.com`
3. Rellena: título, descripción, categoría
4. Sube el archivo HTML del artefacto
5. Clic en **Publicar**

El artefacto aparece automáticamente en la galería de los alumnos.

---

## 7. Comando diario (el más importante)

Cada vez que hagas cualquier cambio en la carpeta:

```bash
git add . && git commit -m "descripción" && git push
```

Eso es todo lo que necesitas para mantener el sitio actualizado.
