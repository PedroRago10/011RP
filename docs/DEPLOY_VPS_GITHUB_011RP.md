# Deploy da 011RP em VPS (Windows + XAMPP)

## Estrategia recomendada (a mais segura)
Use **2 etapas**:
1. **Seed inicial por transferencia direta** (WinSCP/SFTP/RDP zip) para copiar a cidade inteira para a VPS.
2. **Atualizacoes por GitHub** so para codigo/config (sem cache, sem artifacts, sem arquivos temporarios).

Motivo: seu projeto tem muitos GB e arquivos grandes; GitHub tem limite de 100MB por arquivo no git normal.

## O que subir no GitHub
- `resources/` (somente arquivos realmente usados)
- `docs/`
- `start.bat`
- `config.example.cfg`
- `*.sql` (dump de estrutura/dados base, se quiser versionar)
- `.gitignore`

## O que NAO subir no GitHub
- `cache/`
- `artifacts/`
- `txData/`
- `config.cfg` (tem chaves e segredos)
- `server.cfg` (se tiver segredo/local)
- logs e dumps (`*.log`, `*.dmp`)
- backups compactados (`*.rar`, `*.zip`, `*.7z`)

## Importante sobre arquivos grandes
Arquivos acima de 100MB quebram push no GitHub sem LFS.
Na sua base, ha arquivo(s) grandes como:
- `resources/[addons]/[veiculos]/prf_vtr.rar`

Como esse tipo de arquivo e backup/compactado, o ideal e **nao versionar** (ja bloqueado no `.gitignore` por `*.rar`).

## Passo a passo de deploy na VPS

### 1) Preparar estrutura na VPS
- Exemplo de pasta: `C:\FXServer\011RP`
- Suba os arquivos do projeto para essa pasta (seed inicial)
- Garanta que o executavel do FXServer exista em um destes caminhos:
  - `C:\FXServer\artifact\FXServer.exe` (preferido pelo `start.bat`)
  - ou `C:\FXServer\011RP\artifacts\FXServer.exe`

### 2) Banco de dados (XAMPP/MariaDB)
No phpMyAdmin ou MySQL CLI:
1. Criar banco (se nao existir): `creawork`
2. Importar SQL da base (`database.sql` e/ou o dump que voce usa)
3. Confirmar acesso com usuario/senha do MariaDB

### 3) Configurar `config.cfg`
- Copie `config.example.cfg` para `config.cfg`
- Ajuste obrigatoriamente:
  - `set mysql_connection_string`
  - `sv_licenseKey`
  - `set steam_webApiKey`
  - `sets Discord`
  - `sv_maxclients` (se necessario)

## 4) Liberar firewall/porta na VPS
- TCP 30120
- UDP 30120

## 5) Subir servidor
Na pasta da cidade:
- Executar `start.bat`

Se abrir via txAdmin, mantenha o mesmo `config.cfg` como base de inicializacao.

## Fluxo de atualizacao com GitHub

### No seu PC local
1. Commit das alteracoes
2. Push para repo privado

### Na VPS
1. `git pull`
2. Limpar cache quando necessario (pasta `cache/`)
3. Reiniciar servidor

## Primeiro publish: comando sugerido
No repo local, antes do primeiro commit remoto:
```bash
git add .
git status
```
Revise se **nao** entrou `cache/`, `artifacts/`, `config.cfg`.
Depois:
```bash
git commit -m "Base inicial 011RP"
git branch -M main
git remote add origin <URL_DO_REPO_PRIVADO>
git push -u origin main
```

## Checklist rapido quando "nao conecta"
- `sv_licenseKey` valido
- Banco `creawork` importado e conectando
- Portas 30120 TCP/UDP abertas
- Sem erro em recurso essencial (`vrp`, `oxmysql`, `hud`, `spawn`)
- Cache do cliente limpo se trocou muitos arquivos

## Opcional (melhor para longo prazo)
- Manter 2 repos:
  - `011rp-server` (scripts/config/docs)
  - `011rp-assets-private` (assets pesados via LFS ou armazenamento externo)

Assim voce evita travar o deploy por arquivo gigante e ganha update rapido.
