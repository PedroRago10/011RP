# 011RP - Guia de Identidade Visual e Personalizacao

## Objetivo
Este documento lista **o que pode ser personalizado** para deixar a cidade 100% com identidade `011RP` (nome, logo, icones, textos, cores e experiencia visual).

## 1) Nome da cidade e metadados no servidor
Arquivo principal:
- `config.cfg`

Campos mais importantes:
- `sets sv_projectName`
- `sv_hostname`
- `sets tags`
- `set maptype`
- `sets Discord`
- `load_server_icon logo.png`
- `sets banner_detail` e `sets banner_connecting`

## 2) Logos e icones (pontos principais)
### Lista de servidor FiveM
- Icone do servidor: `logo.png` (raiz do projeto)
- Referencia: `config.cfg -> load_server_icon logo.png`

### Loading screen
- Logo principal: `resources/[system]/loading/web-side/logo.png`
- Fundo: `resources/[system]/loading/web-side/background.png`
- Midia opcional:
  - `audio.mp3`
  - `video.mp4`

### HUD (logo fixa na tela)
- Logo HUD: `resources/[exclusive]/hud/web-side/assets/logo.png`
- Referencia HTML: `resources/[exclusive]/hud/web-side/index.html`

### Outros assets de marca detectados
Lista levantada em:
- `docs/_generated/branding_image_files.txt`

## 3) Textos e mensagens de marca
### Boas-vindas / onboarding
- `resources/vrp/modules/base.lua`
- `resources/[exclusive]/initial/shared-side/shared.lua`
- `resources/[exclusive]/initial/server-side/core.lua`

### Titulos de NUI (aba/janela)
- Inventario completo: `docs/_generated/html_titles.md`
- Outliers (titulos ainda fora do padrao 011RP): `docs/_generated/html_titles_outliers.md`

## 4) Paineis que voce pode rebrandear
### Painel ESC / Pause
- `resources/[exclusive]/pause/web-side/index.html`
- `resources/[exclusive]/pause/web-side/assets/*`
- `resources/[exclusive]/pause/server-side/core.lua` (dados exibidos)

### HUD
- `resources/[exclusive]/hud/web-side/index.html`
- `resources/[exclusive]/hud/web-side/css/style.css`
- `resources/[exclusive]/hud/web-side/assets/*`

### Loading
- `resources/[system]/loading/web-side/index.html`
- `resources/[system]/loading/web-side/css.css`

### Menu dinamico (F9/F10/INSERT)
- `resources/[scripts]/dynamic/web-side/index.html`
- `resources/[scripts]/dynamic/client-side/core.lua` (labels e acoes)

### Painel de organizacoes
- `resources/[scripts]/five_orgs_v2/config.lua` (logo da org, loja, textos, comandos)
- `resources/[scripts]/five_orgs_v2/web/build/*`

### Outros paines NUI
- Lista completa (63): `docs/_generated/ui_pages.md`

## 5) Cores, fonte e estilo visual
Os pontos mais fortes para criar identidade unica:
- Loading CSS: `resources/[system]/loading/web-side/css.css`
- HUD CSS: `resources/[exclusive]/hud/web-side/css/style.css`
- Pause CSS: `resources/[exclusive]/pause/web-side/assets/index.fa42ab64.css`
- Hidenfy player: `resources/[exclusive]/hidenfy/web/styles.css`

## 6) Personalizacao de audio e atmosfera
- Musica da entrada: `resources/[system]/loading/web-side/audio.mp3`
- Video da entrada: `resources/[system]/loading/web-side/video.mp4`
- Player musical in-game: `resources/[exclusive]/hidenfy/web/*`

## 7) Identidade de organizacoes
No `five_orgs_v2` voce pode personalizar por organizacao:
- Logo
- Discord
- Frequencia radio
- Presets visuais
- Cargos/prefixos
- Permissoes por cargo

Arquivos:
- `resources/[scripts]/five_orgs_v2/config.lua`
- `resources/[scripts]/five_orgs_v2/server/modules/configurations.lua`

## 8) Checklist rapido de rebranding 011RP
1. Nome/host/tags no `config.cfg`.
2. Trocar `logo.png` da raiz (icone do server list).
3. Trocar logo do loading e fundo do loading.
4. Trocar logo HUD fixa (`hud/assets/logo.png`).
5. Revisar titulos fora do padrao (`html_titles_outliers.md`).
6. Revisar mensagens de boas-vindas e onboarding.
7. Ajustar org panel (`storeUrl`, `serverLogo`, labels, roles).
8. Padronizar Discord/links em todas as UIs.

## 9) Observacoes tecnicas importantes
- Parte das UIs estao em build compilado (arquivos minificados). Ainda da para editar assets e titulos, mas para alteracoes profundas de layout pode ser necessario projeto fonte.
- Mantenha padrao de nomeacao (011RP / 011 Roleplay [Sao Paulo]) em todos os pontos para evitar inconsistencias.
