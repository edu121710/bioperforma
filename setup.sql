-- ============================================
-- BioPerforma · Setup completo de Supabase
-- Ejecuta este script en el SQL Editor de tu
-- proyecto Supabase (supabase.com → SQL Editor)
-- ============================================

-- 1. Tabla principal de artefactos
create table if not exists artefactos (
  id          uuid default gen_random_uuid() primary key,
  titulo      text not null,
  descripcion text,
  categoria   text not null,
  archivo_url text not null,
  created_at  timestamp with time zone default timezone('utc', now())
);

-- 2. Seguridad a nivel de fila (RLS)
alter table artefactos enable row level security;

-- Lectura pública (alumnos sin login)
create policy "Lectura publica artefactos"
  on artefactos for select
  using (true);

-- Solo admin autenticado puede insertar
create policy "Admin inserta artefactos"
  on artefactos for insert
  with check (auth.role() = 'authenticated');

-- Solo admin autenticado puede eliminar
create policy "Admin elimina artefactos"
  on artefactos for delete
  using (auth.role() = 'authenticated');

-- 3. Bucket de almacenamiento público
insert into storage.buckets (id, name, public)
values ('artefactos-html', 'artefactos-html', true)
on conflict (id) do nothing;

-- 4. Políticas de storage
create policy "Lectura publica storage"
  on storage.objects for select
  using (bucket_id = 'artefactos-html');

create policy "Admin sube archivos"
  on storage.objects for insert
  with check (
    bucket_id = 'artefactos-html'
    and auth.role() = 'authenticated'
  );

create policy "Admin elimina archivos"
  on storage.objects for delete
  using (
    bucket_id = 'artefactos-html'
    and auth.role() = 'authenticated'
  );

-- ============================================
-- ✅ Listo. Ahora ve a Authentication → Users
-- y crea el usuario: educorrea11@gmail.com
-- ============================================
