#Requires -Version 5.1
<#
================================================================================
 commit-fase.ps1  (v2.1)
 Wrapper de commit+push das fases + modo STANDALONE seguro.
 Livro: Planejamento de Experimentos em Usinagem
================================================================================

 MUDANCAS v2.1
   - Dropbox e pausado SOMENTE no render (-Render). Commit simples nao mexe
     no Dropbox (antes ele matava/reabria em todo commit e poluia o console).
   - Trava anti-vazamento ignora REMOCOES (permite 'git rm' de internos) e
     bloqueia apenas arquivos adicionados/alterados. Inclui *.bak.

 MUDANCAS v2 (mantidas)
   - Trava anti-vazamento (CF_GuardaVazamento) roda antes de TODO commit.
   - Modo standalone: .\commit-fase.ps1  (git add -A + trava + commit + push).
   - Rejeita mensagem vazia/placeholder.
   - Interface Commit-Fase PRESERVADA (Titulo, Arquivos, AutoPush, Repo).

 USO WRAPPER (igual a antes; nao quebra os orquestradores de fase):
   . .\commit-fase.ps1
   Commit-Fase -Titulo "Fase X.Y: descricao" -Arquivos @("a","b") -AutoPush

 USO STANDALONE (subir mudancas avulsas):
   .\commit-fase.ps1
   .\commit-fase.ps1 -Mensagem "Adiciona esquemas no cap. 3" -AutoPush
   .\commit-fase.ps1 -Render
   Parametros: -Mensagem -AutoPush -Render -Tudo -SemPausarDropbox -Repo

 Ver tambem: setup/EXEMPLOS_COMMIT_FASE.md

 REGRAS DE OURO: 100% ASCII; commit sempre com 'git commit -m'; a trava
 anti-vazamento sempre roda antes do commit.
================================================================================
#>

[CmdletBinding()]
param(
    [string] $Mensagem = "",
    [switch] $AutoPush,
    [switch] $Render,
    [switch] $Tudo,
    [switch] $SemPausarDropbox,
    [string] $Repo = "mariocezar1971/livro-doe-usinagem"
)

# ----------------------------------------------------------------------------
# Trava anti-vazamento (nomes com prefixo CF_ para nao colidir ao dot-source)
# Edite a lista se precisar incluir/retirar padroes.
# ----------------------------------------------------------------------------
$script:CFPadroesBloqueados = @(
    '(^|/)GUIA_',
    '(^|/)DIVULGACAO',
    '(^|/)LANCAMENTO',
    '(^|/)CONVITES',
    '(^|/)RELATORIO_',
    '(^|/)COMANDOS_UTEIS\.',
    '\.mm$',
    '\.bak(\.|$)',
    '(^|/)executar-amostra\.ps1$',
    '(^|/)executar-divulgacao\.ps1$',
    '(^|/)executar-pre-venda\.ps1$',
    '(^|/)executar-entrega-diaD\.ps1$',
    '(^|/)executar-teste-compra\.ps1$',
    '(^|/)KIWIFY',
    '\.cdr$'
)

function CF_ArquivosInternosNoStage {
    # Usa --name-status para IGNORAR remocoes (status D): queremos poder
    # remover internos do repo. Bloqueia apenas A/M/R/C (o que fica no commit).
    $out = git diff --cached --name-status 2>$null
    if([string]::IsNullOrWhiteSpace($out)){ return @() }
    $hits = @()
    foreach($line in ($out -split "`r?`n")){
        if([string]::IsNullOrWhiteSpace($line)){ continue }
        $parts = $line -split "`t"
        $st = $parts[0]
        if($st -like 'D*'){ continue }      # remocao: permitida
        $path = $parts[-1]                   # rename/copy -> destino e o ultimo campo
        foreach($p in $script:CFPadroesBloqueados){
            if($path -match $p){ $hits += $path; break }
        }
    }
    return $hits
}

function CF_GuardaVazamento {
    $hits = CF_ArquivosInternosNoStage
    if($hits.Count -eq 0){ return $true }
    Write-Host "[XX] Arquivos internos no stage (NAO vao ao repo publico):" -ForegroundColor Red
    foreach($h in $hits){ Write-Host ("      - " + $h) -ForegroundColor Red }
    Write-Host "[!!] Removendo do stage..." -ForegroundColor Yellow
    foreach($h in $hits){
        git restore --staged -- "$h" 2>$null
        if($LASTEXITCODE -ne 0){ git reset -q HEAD -- "$h" 2>$null }
    }
    if((CF_ArquivosInternosNoStage).Count -gt 0){
        Write-Host "[XX] Ainda ha internos no stage. Abortando por seguranca." -ForegroundColor Red
        return $false
    }
    Write-Host "[OK] Internos removidos do stage. Revise o .gitignore depois." -ForegroundColor Green
    return $true
}

# ----------------------------------------------------------------------------
# Commit-Fase: modo WRAPPER (interface identica a v1 + trava)
# ----------------------------------------------------------------------------
function Commit-Fase {
    param(
        [Parameter(Mandatory=$true)][string]   $Titulo,
        [Parameter(Mandatory=$true)][string[]] $Arquivos,
        [switch] $AutoPush,
        [string] $Repo = "mariocezar1971/livro-doe-usinagem"
    )

    $adicionados = 0
    foreach ($f in $Arquivos) {
        $achados = Get-ChildItem -Path $f -ErrorAction SilentlyContinue
        if ($achados) {
            foreach ($m in $achados) {
                git add $m.FullName
                Write-Host "[+] $($m.Name)" -ForegroundColor Green
                $adicionados++
            }
        } elseif (Test-Path $f) {
            git add $f
            Write-Host "[+] $f" -ForegroundColor Green
            $adicionados++
        } else {
            Write-Host "[!] $f nao existe" -ForegroundColor Yellow
        }
    }

    if ($adicionados -eq 0) {
        Write-Host "`n[X] Nenhum arquivo adicionado - abortando" -ForegroundColor Red
        return
    }

    # TRAVA ANTI-VAZAMENTO
    if (-not (CF_GuardaVazamento)) { return }
    $staged = git diff --cached --name-only 2>$null
    if ([string]::IsNullOrWhiteSpace($staged)) {
        Write-Host "[X] Nada restou no stage apos a trava - abortando" -ForegroundColor Red
        return
    }

    Write-Host "`n=== Arquivos staged ===" -ForegroundColor Yellow
    git status --short

    Write-Host "`n=== Estatisticas ===" -ForegroundColor Yellow
    git diff --cached --stat

    if ((Read-Host "`nProsseguir com commit? (S/N)") -ne "S") {
        Write-Host "[i] Commit cancelado. Rode 'git reset HEAD' para reverter staging."
        return
    }

    git commit -m $Titulo
    if ($LASTEXITCODE -ne 0) {
        Write-Host "[X] Commit falhou" -ForegroundColor Red
        return
    }

    Write-Host "`n[OK] Commit criado:" -ForegroundColor Green
    git log --oneline -1

    if ($AutoPush) {
        Write-Host "`n=== Push ===" -ForegroundColor Yellow
        git push
        if ($LASTEXITCODE -eq 0) {
            Write-Host "[OK] Push completo" -ForegroundColor Green
            Start-Sleep -Seconds 5
            Write-Host "`n=== Deploy iniciado ===" -ForegroundColor Yellow
            gh run list --repo $Repo --limit 1
        }
    } else {
        Write-Host "`n[i] Para pushar: git push" -ForegroundColor Cyan
    }
}

# ----------------------------------------------------------------------------
# Auxiliares do modo STANDALONE (prefixo CF_)
# ----------------------------------------------------------------------------
function CF_Confirmar($p,$def=$true){
    $sfx = if($def){ "[S/n]" } else { "[s/N]" }
    $r = Read-Host ("  " + $p + " " + $sfx)
    if([string]::IsNullOrWhiteSpace($r)){ return $def }
    return ($r -match '^[sSyY]')
}
function CF_StopDropbox {
    $proc = Get-Process -Name Dropbox -ErrorAction SilentlyContinue
    if($proc){
        try { $script:CFDropboxExe = $proc[0].Path } catch { $script:CFDropboxExe = $null }
        Write-Host "  [..] Pausando Dropbox para evitar locks no render..." -ForegroundColor Gray
        Stop-Process -Name Dropbox -Force -ErrorAction SilentlyContinue
        Start-Sleep -Seconds 2
    } else { $script:CFDropboxExe = $null }
}
function CF_StartDropbox {
    if($script:CFDropboxExe -and (Test-Path $script:CFDropboxExe)){
        Write-Host "  [..] Reabrindo Dropbox..." -ForegroundColor Gray
        Start-Process -FilePath $script:CFDropboxExe -WindowStyle Hidden -ErrorAction SilentlyContinue | Out-Null
    }
}

function Invoke-CFSubida {
    param(
        [string]$Mensagem,[switch]$AutoPush,[switch]$Render,
        [switch]$Tudo,[switch]$SemPausarDropbox,[string]$Repo
    )
    Write-Host ""
    Write-Host "================================================================" -ForegroundColor Cyan
    Write-Host " SUBIR PARA O GITHUB  -  commit-fase.ps1 (standalone)" -ForegroundColor Cyan
    Write-Host "================================================================" -ForegroundColor Cyan

    git rev-parse --is-inside-work-tree 2>$null | Out-Null
    if($LASTEXITCODE -ne 0){ Write-Host "[XX] Nao e um repositorio Git. Rode na raiz do projeto." -ForegroundColor Red; return }
    $temGh  = $null -ne (Get-Command gh -ErrorAction SilentlyContinue)
    $branch = (git rev-parse --abbrev-ref HEAD 2>$null)
    Write-Host ("[OK] Git OK (branch: " + $branch + ")") -ForegroundColor Green
    if(-not $temGh){ Write-Host "[!!] gh nao encontrado: vou pular o acompanhamento da Action" -ForegroundColor Yellow }

    # Render opcional - unico ponto que pausa o Dropbox (lock de arquivos)
    if($Render){
        $quarto = Get-Command quarto -ErrorAction SilentlyContinue
        if($quarto){
            if(-not $SemPausarDropbox){ CF_StopDropbox }
            try { Write-Host "`n=== quarto render ===" -ForegroundColor Yellow; quarto render }
            finally { if(-not $SemPausarDropbox){ CF_StartDropbox } }
        } else { Write-Host "[!!] quarto nao encontrado - pulei o render" -ForegroundColor Yellow }
    }

    $status = git status --porcelain 2>$null
    if([string]::IsNullOrWhiteSpace($status)){ Write-Host "[OK] Arvore limpa - nada para subir." -ForegroundColor Green; return }
    Write-Host "`n=== Mudancas pendentes ===" -ForegroundColor Yellow
    git status --short

    $fazerTudo = [bool]$Tudo
    if(-not $fazerTudo){ $fazerTudo = CF_Confirmar "Adicionar TODAS as mudancas (respeitando .gitignore)?" $true }
    if($fazerTudo){
        git add -A
    } else {
        Write-Host "  Informe os caminhos separados por espaco (ENTER cancela):" -ForegroundColor Gray
        $paths = Read-Host "  Arquivos"
        if([string]::IsNullOrWhiteSpace($paths)){ Write-Host "[!!] Cancelado." -ForegroundColor Yellow; return }
        foreach($p in ($paths -split '\s+')){ if($p){ git add -- $p 2>$null } }
    }

    if(-not (CF_GuardaVazamento)){ return }
    $staged = git diff --cached --name-only 2>$null
    if([string]::IsNullOrWhiteSpace($staged)){ Write-Host "[!!] Nada no stage apos a trava." -ForegroundColor Yellow; return }
    Write-Host "`n=== Vai ao commit ===" -ForegroundColor Yellow
    git diff --cached --name-status | ForEach-Object { Write-Host ("  " + $_) }

    $msg = $Mensagem
    while([string]::IsNullOrWhiteSpace($msg)){
        $msg = Read-Host "`n  Mensagem de commit (curta e descritiva)"
        if([string]::IsNullOrWhiteSpace($msg)){ Write-Host "  [!!] Nao pode ser vazia." -ForegroundColor Yellow }
        elseif($msg -eq "assunto curto"){ Write-Host "  [!!] Use uma mensagem real, nao o placeholder." -ForegroundColor Yellow; $msg = "" }
    }
    if(-not (CF_Confirmar "Confirmar commit?" $true)){ Write-Host "[!!] Cancelado (stage preservado)." -ForegroundColor Yellow; return }
    git commit -m $msg
    if($LASTEXITCODE -ne 0){ Write-Host "[XX] commit falhou" -ForegroundColor Red; return }
    Write-Host "[OK] commit criado" -ForegroundColor Green
    git log --oneline -1

    if($AutoPush -or (CF_Confirmar "Push para o GitHub agora?" $true)){
        git push
        if($LASTEXITCODE -ne 0){ Write-Host "[XX] push falhou" -ForegroundColor Red; return }
        Write-Host "[OK] push concluido - a Action vai publicar em ~3 min" -ForegroundColor Green
        if($temGh){
            Start-Sleep -Seconds 6
            $runId = gh run list --repo $Repo --limit 1 --json databaseId --jq '.[0].databaseId' 2>$null
            if($runId){ Write-Host ("  acompanhando run " + $runId + " (Ctrl+C sai sem cancelar o deploy)") -ForegroundColor Gray; gh run watch $runId --repo $Repo 2>$null }
            else { gh run list --repo $Repo --limit 3 2>$null }
        }
    } else {
        Write-Host "[!!] Commit feito; push NAO realizado. Rode 'git push' quando quiser." -ForegroundColor Yellow
    }
}

# ----------------------------------------------------------------------------
# Dispatcher: dot-source so define as funcoes; execucao direta roda o fluxo.
# ----------------------------------------------------------------------------
if($MyInvocation.InvocationName -ne '.'){
    Invoke-CFSubida -Mensagem $Mensagem -AutoPush:$AutoPush -Render:$Render -Tudo:$Tudo -SemPausarDropbox:$SemPausarDropbox -Repo $Repo
}
