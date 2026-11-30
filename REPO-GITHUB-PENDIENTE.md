# REPO EN GITHUB — PENDIENTE (30-nov-2026)

El repo local está listo en `~/workspace/versat-analisis/`, rama `main`, con un
commit inicial. Falta subirlo a GitHub.

## Por qué no se hizo desde aquí

- El conector de GitHub (App) **NO puede crear repos en la cuenta personal**:
  `POST /user/repos` → 403 `Resource not accessible by integration` (verificado
  con Contratos y Timbra el 30-nov-2026).
- El push por git CLI desde esta VM **no tiene credenciales** (`gh` sin login,
  sin credential helper).
- La vía del conector (`push-files`) es solo un snapshot (un commit, sin
  historial, sin binarios, máx. 2.000 archivos / 16 MiB UTF-8). Este repo
  curado tiene 145 archivos y 4,2 MB de texto UTF-8, **pero incluye 7 binarios**
  (2 `.docx` y 5 `.png` en `entregables/manual/`), así que **no cabe por
  snapshot tal cual**: habría que excluir los binarios o usar un push git
  normal. Con push git normal cabe entero y con historial.

## Pasos que faltan

1. **Rodolfo crea el repo vacío y privado** `rodolfovictoria/versat-analisis`
   desde su Chrome con sesión iniciada (github.com/new → privado, sin README,
   sin .gitignore, sin licencia).
2. **Push con historial** (recomendado, conserva el commit inicial y los
   binarios). Desde una máquina con git autenticado como Rodolfo:
   ```sh
   cd ~/workspace/versat-analisis   # o la copia que se le pase
   git remote add origin https://github.com/rodolfovictoria/versat-analisis.git
   git push -u origin main
   ```
3. **Alternativa sin credenciales git** (solo si no hay otra vía): subir por
   snapshot con el conector, excluyendo los 7 binarios de `entregables/manual/`
   (se pierden el historial y los dos manuales `.docx` + imágenes; habría que
   subirlos después por la web de GitHub). No es la vía recomendada.
4. Verificar en GitHub que el repo contiene los 145 archivos y que
   `docs/ESTADO.md` se ve bien.

## Qué se sube

- 145 archivos, 4,2 MB: `conocimiento/` (diagrama, kb, manuales-resúmenes,
  normas, procedimientos solo metadatos, rea, yhd), `entregables/`,
  `skill/local-versat-expert/`, `docs/ESTADO.md`, `README.md`, `.gitignore`.
- No se sube: ejecutable (177 MB), backup BD [RYV] (179 MB), `versat_sp.zip`
  ni código T-SQL descifrado, manuales oficiales en PDF, ayuda `.chm`,
  notas internas ni datos reales. Ver README.md.
