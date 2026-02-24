# 011RP - Catalogo Completo da Base (Visao Comercial)

## 1) Resumo da stack
- Framework principal: `vRP` (nao e QBCore).
- Gerenciamento: `txAdmin`.
- Banco: `MariaDB` via `oxmysql`.
- Voz: `pma-voice`.
- Painel admin: comando `/admin` (resource `adminmenu`) + painel dinamico (`INSERT`).

## 2) Numeros gerais da base
- Veiculos (models): **805** (`docs/_generated/vehicles_models.txt`)
- Veiculos (nomes catalogados): **808** (`docs/_generated/vehicles_names.txt`)
- Classes de veiculos: **26** (total 840 registros) (`docs/_generated/vehicles_classes.md`)
- Itens do inventario: **763** (`docs/_generated/items_keys.txt`)
- Imagens de itens no inventario: **2652** (`resources/vrp/config/inventory`)
- Grupos/perfis (vRP): **54** (`docs/_generated/groups.json`)
- Comandos unicos detectados: **199** (`docs/_generated/commands_unique.txt`)
- UI/NUI pages: **63** (`docs/_generated/ui_pages.md`)
- Titulos HTML detectados: **57** (`docs/_generated/html_titles.md`)
- Tatuagens catalogadas: **966** (`docs/_generated/tattoos_counts.txt`)
- Emotes/anims catalogadas: **1599** (`docs/_generated/animations_top_keys.txt`)
- Tabelas do banco: **56** (`docs/_generated/db_tables.txt`)

## 3) Recursos da base (modulos)
- `exclusive`: **38** resources (`docs/_generated/resources_exclusive.txt`)
- `scripts`: **43** resources (`docs/_generated/resources_scripts.txt`)
- `system`: **6** resources (`docs/_generated/resources_system.txt`)
- `works`: **7** resources (`docs/_generated/works_resources.txt`)
- `addons` custom:
  - Roupas: 3 packs
  - Mapas: 11 packs
  - Veiculos: 3 packs
  - Armas: 10 packs
  - Lista: `docs/_generated/resources_addons.txt`

## 4) Perfis (roles) e organizacoes
### Tipos de grupo (vRP)
Resumo por tipo em `docs/_generated/groups_by_type.md`.

Principais blocos:
- Policia (8 grupos)
- Hospital (2)
- Mecanica (2)
- Favela (12)
- Contrabando (4)
- Armamento (3)
- Municao (2)
- Lavagem (3)
- Desmanche (2)
- Premium (5)
- Governo (1)

### Staff (hierarquia)
Grupo `Admin`:
- Nivel 1: Administrador
- Nivel 2: Moderador
- Nivel 3: Suporte

### VIPs
- `Bronze`, `Prata`, `Ouro`, `Diamante`, `Patrocinador`
- Integracao com beneficios no menu dinamico (ex.: vestuario premium)

### Painel de Organizacoes (`five_orgs_v2`)
- Comandos: `/org` e `/orgadm`
- Grupos mapeados no config: `docs/_generated/five_orgs_top_groups.txt`
- Permite banco de fac, cargos, permissoes, metas, alertas, presets, radio e logs.

## 5) Veiculos
Top classes por volume:
- Emergencia: 108
- Muscles: 78
- VIPs: 72
- Off-Roads: 59
- Motocicletas: 56
- Embarcacoes: 46

Detalhamento completo:
- Classes e contagem: `docs/_generated/vehicles_classes.md`
- Models: `docs/_generated/vehicles_models.txt`
- Nomes: `docs/_generated/vehicles_names.txt`

## 6) Roupas, skin e tatuagem
- Skinshop com **15 categorias** (calca, braco, camisa, torso, colete, sapato, mascara, mochila, chapeu, oculos, etc).
- Tatuagens:
  - Masculino: torso/head/arms/legs/hair
  - Feminino: torso/head/arms/legs/hair
  - Total: **966** entradas (`docs/_generated/tattoos_counts.txt`)
- Uniformes de servico e presets por cargo em resources dinamicas.

## 7) Empregos e atividades
### Trabalhos base (`[works]`)
- `bus`, `deliver`, `farmer`, `routes`, `taxi`, `tractor`, `trucker`

### Entregas (`deliver`)
- Jobs: `CluckinBell`, `Lumberman`, `McDonalds`, `Milkman`, `Postalman`, `Transporter`
- Lista: `docs/_generated/deliver_jobs.txt`

### Rotas (`routes`)
- Pontos de coleta por grupo/territorio: **25** (`docs/_generated/routes_collect_names.txt`)
- Pontos de entrega: **8** (`docs/_generated/routes_delivery_names.txt`)

## 8) Comandos (player e staff)
### Player (base)
Lista objetiva em `docs/_generated/commands_player.txt`.
Exemplos:
- `/me`, `/e`, `/911`, `/112`
- binds: `Lock`, `Engine`, `HandsUp`, `Crouch`, `Cancel`, etc.

### Admin/Staff
Lista objetiva em `docs/_generated/commands_admin.txt`.
Exemplos:
- Punicao/controle: `ban`, `unban`, `kick`, `wl`, `unwl`
- Gestao de grupos: `group`, `ungroup`, `ugroups`
- Economia: `money`, `gemstone`, `setbank/rembank` (via menu dinamico)
- Veiculos: `addveh`, `remveh`, `tuning`, `fix`, `hash`
- Teleporte/utilitarios: `tpto`, `tptome`, `tpway`, `cds`, `tpcds`, `nc`

Mapa completo comando->arquivo:
- `docs/_generated/commands_by_file.md`

## 9) Paineis e interfaces
Paineis/NUI principais:
- HUD
- Pause/ESC
- Inventario
- Banco
- Smartphone
- Garagens
- Skinshop / Barbershop / Tattoo
- Police / Adminmenu / Dynamic
- Organizacoes (`five_orgs_v2`)

Inventario completo de interfaces:
- `docs/_generated/ui_pages.md`
- `docs/_generated/html_titles.md`

## 10) Banco de dados (escopo funcional)
Tabelas importantes:
- Conta/personagem: `accounts`, `characters`, `playerdata`, `entitydata`
- Punicoes: `banneds`, `warrants`, `prison`
- Economia: `transactions`, `taxs`, `fines`, `investments`, `invoices`
- Veiculos/imoveis: `vehicles`, `propertys`, `warehouse`
- Organizacoes: `organizations`, `org_transactions`, `five_orgs_*`
- Smartphone: blocos `smartphone_*`

Lista completa: `docs/_generated/db_tables.txt`

## 11) Anexos (listas completas)
Tudo que foi inventariado tecnicamente esta em:
- `docs/_generated/vehicles_*`
- `docs/_generated/groups*`
- `docs/_generated/commands*`
- `docs/_generated/ui_pages*`
- `docs/_generated/html_titles*`
- `docs/_generated/resources_*`
- `docs/_generated/db_tables.txt`
- `docs/_generated/items_*`
- `docs/_generated/tattoos_counts.txt`
- `docs/_generated/animations_top_keys.txt`
