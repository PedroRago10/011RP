# Tutorial - Instalacao, Operacao e Gestao da Base 011RP

## 1) Pre-requisitos
- Windows 10/11
- GTA V + FiveM
- `XAMPP` (MariaDB ativo)
- Build do FXServer
- Chave da CFX (`sv_licenseKey`)
- Steam Web API Key (`steam_webApiKey`)

## 2) Estrutura esperada
- Base: `C:\Users\Pedro\Documents\011RP`
- Artifact esperado pelo start: `C:\FXServer\artifact\FXServer.exe`
- Arquivo de start: `start.bat`
- Config principal: `config.cfg`

## 3) Banco de dados (MariaDB)
### Nome do banco desta base
- `creawork` (ja configurado em `config.cfg`)

### Importacao inicial
Opcao A (phpMyAdmin/Heidi):
1. Criar DB `creawork`.
2. Importar `database.sql` (raiz do projeto).

Opcao B (linha de comando):
```bat
C:\xampp\mysql\bin\mysql.exe -u root -e "CREATE DATABASE IF NOT EXISTS creawork CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;"
C:\xampp\mysql\bin\mysql.exe -u root creawork < C:\Users\Pedro\Documents\011RP\database.sql
```

## 4) Configuracao principal
Arquivo: `config.cfg`

Pontos obrigatorios:
- `set mysql_connection_string "server=127.0.0.1;uid=root;password=;database=creawork;port=3306;charset=utf8mb4"`
- `sv_licenseKey "..."`
- `set steam_webApiKey "..."`
- `sv_maxclients` (conforme seu plano)
- `sets sv_projectName` / `sv_hostname`

## 5) Como subir o servidor
### Metodo 1 (recomendado no seu projeto)
- Executar `start.bat`.

### Metodo 2 (txAdmin)
- `txAdmin` ja esta apontando para: `C:/Users/Pedro/Documents/011RP/` (arquivo: `C:/FXServer/txData/default/config.json`).
- Abra o painel web do txAdmin (normalmente `http://localhost:40120`) e inicie o profile.

## 6) Comandos de operacao (console)
No console/txAdmin:
- `refresh` -> atualiza lista de resources
- `ensure nome_resource` -> inicia resource
- `restart nome_resource` -> reinicia resource
- `stop nome_resource` -> para resource

## 7) Limpeza de cache (server + client)
> Feche FiveM antes de limpar cache do cliente.

### Cache do servidor
- Apagar pasta: `C:\Users\Pedro\Documents\011RP\cache`

### Cache do FiveM (cliente)
Apagar (se existirem):
- `%localappdata%\FiveM\FiveM.app\data\cache`
- `%localappdata%\FiveM\FiveM.app\data\server-cache`
- `%localappdata%\FiveM\FiveM.app\data\server-cache-priv`
- `%localappdata%\FiveM\FiveM.app\data\nui-storage`

## 8) Como setar Admin/Moderador/Suporte
### Metodo 1 (in-game - recomendado)
Com uma conta staff logada:
- Admin: `/group PASSAPORTE Admin 1`
- Moderador: `/group PASSAPORTE Admin 2`
- Suporte: `/group PASSAPORTE Admin 3`
- Remover staff: `/ungroup PASSAPORTE Admin`
- Consultar grupos de um ID: `/ugroups PASSAPORTE`

Observacao de seguranca:
- No arquivo `resources/[scripts]/admin/server-side/core.lua`, o comando `/group` esta sem checagem de permissao ativa (o `if` foi comentado).
- Antes de abrir ao publico, corrija essa validacao para impedir abuso.

### Metodo 2 (direto no banco)
Permissoes ficam em `entitydata` na chave `Permissions:Admin`.

Exemplo para dar Admin nivel 1 ao passaporte `2`:
```sql
INSERT INTO entitydata(dkey,dvalue)
VALUES ('Permissions:Admin','{}')
ON DUPLICATE KEY UPDATE dkey = dkey;

UPDATE entitydata
SET dvalue = JSON_SET(COALESCE(NULLIF(dvalue,''),'{}'), '$."2"', 1)
WHERE dkey = 'Permissions:Admin';
```

Para Moderador nivel 2, troque o `1` por `2`.
Para remover:
```sql
UPDATE entitydata
SET dvalue = JSON_REMOVE(dvalue, '$."2"')
WHERE dkey = 'Permissions:Admin';
```

## 9) Whitelist, ban e permissao
In-game:
- Liberar WL: `/wl ACCOUNT_ID`
- Remover WL: `/unwl ACCOUNT_ID`
- Banir: `/ban PASSAPORTE DIAS`
- Desbanir: `/unban PASSAPORTE`

Banco:
```sql
UPDATE accounts SET whitelist = 1 WHERE id = 10; -- liberar WL
UPDATE accounts SET whitelist = 0 WHERE id = 10; -- remover WL
DELETE FROM banneds WHERE license = 'license:xxxxxxxx';
```

## 10) Consultas uteis no banco
### Ver passaportes/personagens
```sql
SELECT id, name, name2, phone, license
FROM characters
WHERE deleted = 0
ORDER BY id DESC;
```

### Descobrir account_id + passaporte juntos
```sql
SELECT a.id AS account_id, a.license, c.id AS passport, c.name, c.name2
FROM accounts a
LEFT JOIN characters c ON c.license = a.license AND c.deleted = 0
ORDER BY a.id DESC;
```

### Dar/remover saldo bancario
```sql
UPDATE characters SET bank = bank + 50000 WHERE id = 2;
UPDATE characters SET bank = GREATEST(bank - 50000,0) WHERE id = 2;
```

### Dar/remover gemas
```sql
UPDATE accounts SET gems = gems + 1000 WHERE id = 10;
UPDATE accounts SET gems = GREATEST(gems - 1000,0) WHERE id = 10;
```

### Veiculos (adicao direta)
```sql
INSERT IGNORE INTO vehicles(Passport,vehicle,plate,work,tax)
VALUES (2,'sultanrs','ABC1234','false',UNIX_TIMESTAMP() + 604800);
```

## 11) Comandos de gestao da cidade (staff)
- Painel adminmenu: `/admin`
- Menu dinamico admin: tecla `INSERT`
- Menu player: `F9`
- Menu servico/faccao: `F10`
- Painel org: `/org`
- Painel org admin: `/orgadm NOME_DA_ORG`

Listas completas:
- Admin: `docs/_generated/commands_admin.txt`
- Player: `docs/_generated/commands_player.txt`
- Mapa de comandos por arquivo: `docs/_generated/commands_by_file.md`

## 12) Troubleshooting rapido
### Travado em "Awaiting scripts"
1. Ver console do servidor e F8 do cliente.
2. Reiniciar resources criticos: `vrp`, `hud`, `inventory`, `dynamic`, `skinshop`.
3. Limpar cache server + client.

### Erro de conexao HTTP 403 / "Not a valid client"
1. Fechar FiveM.
2. Limpar cache do FiveM (secao 7).
3. Atualizar FiveM para build atual.
4. Reiniciar PC/roteador e tentar novamente.

### Erros de SQL
1. Confirmar MariaDB ativo no XAMPP.
2. Confirmar DB `creawork` e importacao do SQL.
3. Revisar `mysql_connection_string` no `config.cfg`.

## 13) Backup recomendado
Antes de alteracoes grandes:
- Backup do banco `creawork`.
- Backup da pasta `resources`.
- Backup de `config.cfg`.
