# vim-javacup

Sintaxis de Vim/Neovim para ficheros de especificación de **Java CUP** (`*.cup`),
con filetype propio `cup` y resaltado del código Java embebido en las acciones.

Este repositorio es un **fork parcheado** de
[`vim-scripts/cup.vim`](https://github.com/vim-scripts/cup.vim), pensado para
funcionar en Neovim moderno (probado en Neovim 0.13). No es un fork oficial ni
está afiliado a los autores originales, a vim-scripts, a JFlex ni al proyecto
Java CUP.

- **Versión:** 0.1.0
- **Fecha del fork:** 2026-12-14
- **Filetype:** `cup`
- **Repositorio:** <https://github.com/iagogarrido/vim-javacup>
- **Licencia:** GPL-2.0-only (ver [LICENSE](LICENSE))

---

## Aviso: proyecto generado por una IA

Este repositorio lo creó un **agente de IA** el **2026-12-14**, a partir de
instrucciones de un usuario humano:

- Agente: **OpenCode**
- Modelo: **DeepSeek V4.1 Flash Free**
- Tareas realizadas por la IA: investigación, adaptación del código original,
  parches, fichero de detección de filetype, pruebas en Neovim y este README.

El código de base **no lo escribió la IA**: `syntax/cup.vim` es una versión
modificada del trabajo de Jon Siddle, que a su vez adapta el syntax file de
JFlex de Gerwin Klein. La IA solo aplicó los cambios documentados en
[Cambios respecto al original](#cambios-respecto-al-original).

> **Sin garantía.** El código se ofrece tal cual, sin garantía de ningún tipo.
> Está revisado con pruebas automatizadas básicas, pero no ha pasado una
> auditoría humana exhaustiva. Úsalo bajo tu responsabilidad y revisa los
> cambios antes de confiar en él en entornos críticos.

---

## Estado del proyecto y soporte

Este es un **fork personal**, sin relación oficial con los autores originales ni
con los proyectos Java CUP o JFlex. Se mantiene de forma voluntaria y **sin
compromiso de soporte**, actualizaciones o corrección de errores. Si lo
encuentras y algo no funciona, puedes abrir un issue, pero no hay garantía de
respuesta ni de que se vaya a arreglar.

Se distribuye bajo GPL-2.0-only. La ausencia de garantía y la limitación de
responsabilidad están en las secciones 11 y 12 de [LICENSE](LICENSE), que es el
texto vinculante. Nada de lo indicado en este README restringe los derechos que
la GPL concede a quien recibe el código.

---

## Código de origen y atribuciones

| Dato | Valor |
|---|---|
| Proyecto original | `vim-scripts/cup.vim` — “CUP Syntax highlighting” |
| Repositorio original | <https://github.com/vim-scripts/cup.vim> |
| Fichero del que deriva | [`syntax/cup.vim`](https://github.com/vim-scripts/cup.vim/blob/master/syntax/cup.vim) |
| Commit de referencia | `7450f7e0745eec5c16755770706aea30abb4e0ab` |
| Fecha del commit | 2008-07-06 (“Version 1.0: Initial upload”) |
| Autor original | **Jon Siddle** `<jon@trapdoor.org>` |
| Cabecera del original | `Last Change: 21/3/2007` |
| Publicación original | vim.org script id 2284 — <https://www.vim.org/scripts/script.php?script_id=2284> |
| SHA-256 del original | `6287e9be7580079e7e604676b95ebe98ab3b322b76757ebca1a86aa035b0bf7d` |

El propio original declara en su cabecera:

```vim
" Adapted from the jflex syntax file by Gerwin Klein
```

Ese `jflex.vim` es el syntax file de **JFlex**, mantenido por **Gerwin Klein**
`<lsf@jflex.de>` (JFlex 1.4.1, 1998–2005). De ahí procede la estructura de
`cupStart`, el uso de `@javaTop` y parte de los grupos de resaltado.

Puedes comprobar la procedencia del código original con:

```sh
curl -fsSL https://raw.githubusercontent.com/vim-scripts/cup.vim/7450f7e0745eec5c16755770706aea30abb4e0ab/syntax/cup.vim \
  | sha256sum
# 6287e9be7580079e7e604676b95ebe98ab3b322b76757ebca1a86aa035b0bf7d  -

# Diferencias completas entre el original y este fork:
diff -u <(curl -fsSL https://raw.githubusercontent.com/vim-scripts/cup.vim/7450f7e0745eec5c16755770706aea30abb4e0ab/syntax/cup.vim) \
        syntax/cup.vim
```

### Autoría de este fork

- Cambios, parches y `ftdetect/cup.vim`: generados por IA bajo dirección humana
  (ver aviso anterior). No se atribuyen a Jon Siddle ni a Gerwin Klein.
- Los avisos de copyright originales se conservan íntegros en
  `syntax/cup.vim`.

---

## Cadena de licencias (y por qué GPL-2.0)

Este punto es importante para que el fork sea legal y transparente:

1. **`vim-scripts/cup.vim` no incluye fichero de licencia.** Consultado el
   2026-12-14, la API de GitHub devuelve `license: null` para ese repositorio, y
   el árbol solo contiene `syntax/cup.vim` y `README`/metadatos del espejo. Es
   decir, el upstream **no concede una licencia explícita**.
2. **El upstream declara ser una adaptación de `jflex.vim`.** La versión de
   JFlex de la época (1.4.x, 2005–2007) se distribuía bajo la **GNU General
   Public License**; sus fuentes indican “GNU General Public License” y el
   fichero `COPYRIGHT` de JFlex 1.4.1 reproduce los términos de la **GPL v2**.
3. JFlex **1.5 en adelante** pasó a licencia BSD-3-Clause, pero ese cambio **no
   se aplica retroactivamente** al `jflex.vim` de 2007 del que deriva `cup.vim`.

Por coherencia con la cadena anterior, este fork se distribuye bajo
**GPL-2.0-only** (GNU GPL versión 2, sin cláusula “o posterior” explícita en el
original). El texto completo está en [LICENSE](LICENSE).

> **Nota de buena fe:** si el titular de algún derecho considera que esta
> atribución o licencia no es correcta, puede abrir un issue en este
> repositorio y el fork se corregirá, retirará o re-licenciará según proceda.
> El objetivo es respetar el trabajo original, no apropiárselo.

### Cumplimiento GPL en este repositorio

- [x] Texto completo de la GPL v2 en `LICENSE`.
- [x] Avisos de copyright originales conservados en `syntax/cup.vim`.
- [x] Aviso prominente de modificación con fecha (GPL §2.a) en la cabecera de
      `syntax/cup.vim` y en el historial de este README.
- [x] Atribución explícita a Jon Siddle y a Gerwin Klein.
- [x] Código fuente completo disponible en este mismo repositorio.
- [x] Distribución sin garantía, con la limitación de responsabilidad de la GPL.
- [x] Sin relicenciamiento a una licencia incompatible.

El proyecto se distribuye **solo como código fuente**; no hay binarios que
acompañen a la licencia.

---

## Cambios respecto al original

Estos son todos los cambios aplicados sobre
`vim-scripts/cup.vim@7450f7e`:

1. **Corrección de `E475` en Neovim.**
   El original tenía `syn region cupStart start="" end=""`. Neovim rechaza los
   patrones vacíos con `E475: Invalid argument`. Se sustituyó por una región que
   abarca todo el fichero:
   ```vim
   syn region cupStart start="\%^" end="\%$" contains=@cupOptions
   ```
2. **Prioridad de `package` en Java.**
   `syntax/java.vim` define `package` como keyword (`javaExternal`) y, al tener
   prioridad sobre el inicio de ancho cero de `cupStart`, impedía que arrancara
   el contenedor CUP. Se limpia ese grupo y se vuelve a definir solo para
   `import` y `native`; `cupDef` resalta `package`/`import` en ficheros CUP.
3. **Sincronización para ficheros largos.**
   `syn sync minlines=10` se cambió por `syn sync clear` + `syn sync fromstart`,
   porque `cupStart` cubre todo el fichero. Sin esto, el resaltado CUP se perdía
   a partir de cierta línea (reproducido con un fichero de 130 líneas).
4. **Nuevas construcciones de CUP.**
   - `start with` → `cupDef`
   - `%prec` → `cupOperator`
   - `init with {: ... :}` → `cupCodeInclude`
   - `scan with {: ... :}` → `cupCodeInclude`
5. **`hi link` → `hi def link`.**
   Así el plugin no pisa los colores que el usuario haya definido; solo aporta
   valores por defecto.
6. **Eliminado el `if version >= 600`.**
   Neovim siempre es ≥ 6.0; se mantiene solo `runtime! syntax/java.vim` y
   `unlet! b:current_syntax`.
7. **Reindentación y limpieza de comentarios** de la cabecera, sin cambiar la
   semántica del resaltado.
8. **Cabecera legal:** copyright, `SPDX-License-Identifier: GPL-2.0-only` y
   aviso de modificación fechado.
9. **Nuevo `ftdetect/cup.vim`:** detecta `*.cup` y asigna `setf cup`.
10. **Este README** con la trazabilidad completa.

No se han cambiado los nombres de los grupos de resaltado ni los enlaces a
grupos estándar de Vim (`Keyword`, `Macro`, `Typedef`, etc.), para mantener
compatibilidad con configuraciones y colores existentes.

---

## Estructura del repositorio

```text
vim-javacup/
├── LICENSE              # GNU GPL v2 (texto completo)
├── README.md            # este documento
├── ftdetect/
│   └── cup.vim          # *.cup -> filetype=cup
└── syntax/
    └── cup.vim          # sintaxis CUP + Java embebido
```

No se incluye `plugin/`, `after/` ni configuración de Neovim/LazyVim: el repo es
autónomo y solo aporta filetype y sintaxis.

---

## Instalación

Repositorio principal: <https://github.com/iagogarrido/vim-javacup>

### Neovim + lazy.nvim (instalación principal, desde GitHub)

Añade este spec en tu configuración de plugins. Lazy.nvim clonará el
repositorio automáticamente.

En **LazyVim**, la forma recomendada es crear un fichero aparte dentro de
`lua/plugins/`; LazyVim importa automáticamente todos los ficheros de ese
directorio, así que no hace falta tocar `lua/config/lazy.lua`:

```lua
-- ~/.config/nvim/lua/plugins/vim-javacup.lua
return {
  {
    url = "https://github.com/iagogarrido/vim-javacup",
    name = "vim-javacup",
    lazy = false, -- asegura que ftdetect se cargue al inicio
  },
}
```

Si usas **lazy.nvim sin LazyVim**, añade el mismo spec dentro de la lista que
pasas a `require("lazy").setup({ ... })` en tu `init.lua`.

Para actualizarlo: `:Lazy update vim-javacup`.

### Paquetes nativos (desde GitHub)

Si no usas un gestor de plugins, clona el repositorio en el directorio de
paquetes de tu editor.

**Neovim:**

```sh
git clone https://github.com/iagogarrido/vim-javacup \
  ~/.local/share/nvim/site/pack/plugins/start/vim-javacup
```

**Vim:**

```sh
git clone https://github.com/iagogarrido/vim-javacup \
  ~/.vim/pack/plugins/start/vim-javacup
```

### Instalación desde un clon local

Si prefieres tener el código en tu equipo (por ejemplo, en `~/src/vim-javacup`)
y enlazarlo o apuntarlo desde el editor:

**lazy.nvim con `dir`** (en LazyVim, en el mismo
`~/.config/nvim/lua/plugins/vim-javacup.lua`, sustituyendo el spec de GitHub):

```lua
return {
  {
    dir = "~/src/vim-javacup",
    lazy = false,
  },
}
```

**runtimepath manual:**

```vim
set runtimepath+=~/src/vim-javacup
filetype plugin indent on
syntax on
```

**Enlace simbólico en el directorio de paquetes de Neovim:**

```sh
ln -s ~/src/vim-javacup \
  ~/.local/share/nvim/site/pack/plugins/start/vim-javacup
```

Este repositorio **no modifica** tu configuración de Neovim ni de LazyVim.

---

## Uso

Crea un fichero `grammar.cup`:

```cup
package java_cup;
import java_cup.runtime.*;

terminal Integer NUMBER;
terminal PLUS, MINUS;
non terminal Integer expr;

precedence left PLUS;

start with expr;

expr ::= expr:e1 PLUS expr:e2 {: RESULT = e1 + e2; :}
     | expr:e1 MINUS expr:e2 {: RESULT = e1 - e2; :}
     | NUMBER:n {: RESULT = n; :}
     ;
```

Al abrirlo, `:set filetype?` debe mostrar `filetype=cup` y `:set syntax?`
`syntax=cup`.

---

## Verificación realizada

Probado con **Neovim 0.13.0** en modo headless, sin cargar la configuración del
usuario (`-u NONE` + `runtimepath`), incluyendo:

- `ft=cup`, `syntax=cup`, `b:current_syntax = "cup"`.
- Sin errores en `:messages`.
- Resaltado correcto de `package`, `import`, `terminal`, `non terminal`,
  `precedence`, `start with`, reglas, `::=`, `%prec` y acciones `{: ... :}`.
- Acciones con Java embebido (`@javaTop`, `new`, operadores, etc.).
- Fichero de 130 líneas para validar `syn sync fromstart`.
- Ficheros con y sin línea `package` inicial.

---

## Limitaciones

- **No hay tree-sitter**: hasta la fecha no existe un parser tree-sitter
  mantenido para Java CUP. Esto es resaltado basado en expresiones regulares de
  Vim, no un parser semántico.
- El original es de 2007; CUP ha evolucionado poco, pero pueden faltar
  construcciones exóticas.
- El resaltado de Java embebido depende de `syntax/java.vim` incluido en Vim o
  Neovim.
- `syn sync fromstart` puede ser más costoso en ficheros enormes; es el precio
  de tener un contenedor que abarca todo el fichero.

---

## Agradecimientos

- **Jon Siddle** — autor original de `cup.vim`.
- **Gerwin Klein** — autor del syntax file de JFlex, del que deriva el original.
- Mantenedores de **vim-scripts** por preservar el script.
- Comunidad de **Java CUP** y **JFlex**.

---

## Historial

- **2026-12-14 — 0.1.0**
  - Fork inicial de `vim-scripts/cup.vim@7450f7e`.
  - Corrección de `E475`, prioridad de `package`, `syn sync fromstart`.
  - Añadidos `start with`, `%prec`, `init with`, `scan with`.
  - Añadido `ftdetect/cup.vim`.
  - Documentación legal y de autoría.
