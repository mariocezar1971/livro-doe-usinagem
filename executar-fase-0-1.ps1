# ============================================================================
# executar-fase-0-1.ps1
#
# Orquestrador da Fase 0.1 - Decisoes Editoriais Fundadoras
# As 5 decisoes de base do livro. Status atual: 5/5 FECHADAS.
# O trabalho agora e de EXECUCAO, conduzido pela Fase 8 (pre-lancamento).
#
# Persistencia:
#   setup/fase-0-1-progresso.json   - estado (JSON, dedup por id)
#   setup/FASE_0_1_DECISOES.md      - decisoes documentadas (gerado)
#
# USO:
#   .\executar-fase-0-1.ps1            # registra/atualiza as 5 e mostra o painel
#   .\executar-fase-0-1.ps1 -Status    # so mostra (nao grava)
#   .\executar-fase-0-1.ps1 -Item 4    # atualiza so a decisao N (ex.: 4 e 5 mudaram em 13/10)
#   .\executar-fase-0-1.ps1 -Reset     # zera (confirma); depois rode de novo
#
#   Conferir o texto registrado:  Get-Content .\setup\FASE_0_1_DECISOES.md
#
# PADRAO DE PUBLICACAO (git dentro do Dropbox; vale para qualquer item):
#   git config windows.appendAtomically false                          # uma vez por repo
#   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force  # por janela
#   Pausar o Dropbox na bandeja antes de render/commit (evita os error 32/1224)
#
# 100% ASCII, PowerShell 5.1 compativel, UTF-8 sem BOM
# ============================================================================

param(
    [ValidateRange(1,5)]
    [int]$Item = 0,
    [switch]$Status,
    [switch]$Reset
)

$ErrorActionPreference = 'Continue'
try {
    $pm = [System.Environment]::GetEnvironmentVariable('PATH','Machine')
    $pu = [System.Environment]::GetEnvironmentVariable('PATH','User')
    $env:PATH = ((@($pm,$pu) | Where-Object { $_ }) -join ';')
} catch { }

$PastaSetup = '.\setup'
$ArqJson    = '.\setup\fase-0-1-progresso.json'
$ArqDoc     = '.\setup\FASE_0_1_DECISOES.md'
$UrlOficial = 'https://mariocezar1971.github.io/livro-doe-usinagem/'

# ---------------------------- HELPERS DE SAIDA ----------------------------
function Write-Titulo($t) {
    Write-Host ''
    Write-Host ('=' * 70) -ForegroundColor Blue
    Write-Host $t -ForegroundColor Blue
    Write-Host ('=' * 70) -ForegroundColor Blue
}
function Write-OK($m)   { Write-Host ('[OK]   ' + $m) -ForegroundColor Green }
function Write-Info($m) { Write-Host ('[i]    ' + $m) -ForegroundColor Cyan }
function Write-Warn($m) { Write-Host ('[!]    ' + $m) -ForegroundColor Yellow }
function Write-Item($m) { Write-Host ('       ' + $m) }

# ---------------------- DECISOES CANONICAS (verdade) ----------------------
# Itens 4 e 5 atualizados em 13/10; item 3 decidido (Kiwify + Amazon KDP).
function Get-Decisoes {
    @(
        [pscustomobject]@{
            id = 1; nome = 'Titulo e subtitulo'; estado = 'Implementado'
            valor = 'Planejamento de Experimentos em Usinagem / Fatorial, RSM e otimizacao multiresposta aplicados as ligas de aluminio'
            detalhe = @(
                'Titulo:    Planejamento de Experimentos em Usinagem',
                'Subtitulo: Fatorial, RSM e otimizacao multiresposta aplicados as ligas de aluminio',
                'Consistente com _quarto.yml (campos title / subtitle).'
            )
        }
        [pscustomobject]@{
            id = 2; nome = 'Publico-alvo primario (ampliado)'; estado = 'Implementado'
            valor = 'Pos-graduacao + Graduacao em engenharia + Engenheiro industrial'
            detalhe = @(
                '1o) Pos-graduacao (Eng. Mecanica, Producao, Materiais)',
                '2o) Graduacao em engenharia (DOE, metrologia, usinagem, fabricacao)',
                '3o) Engenheiro industrial (processo, qualidade, P&D)',
                'Implementado na secao "A quem se destina" do Prefacio (index.qmd).'
            )
        }
        [pscustomobject]@{
            id = 3; nome = 'Preco / plataforma'; estado = 'Decidido (montagem na Fase 8)'
            valor = 'Acesso pago: Kiwify (digital R$49 pre / R$79 cheio) + Amazon KDP (impresso)'
            detalhe = @(
                'Modelo: ACESSO PAGO - a pessoa paga e recebe o livro.',
                'Digital (PDF/EPUB): Kiwify. Preco R$49 na pre-venda / R$79 cheio.',
                'Impresso: Amazon KDP (print-on-demand). Preco a definir no KDP.',
                'Site publico (GitHub Pages) vira VITRINE: landing + amostra (Cap 4) + botao de compra.',
                'Pre-requisito critico: o livro completo precisa SAIR do ar publico (deixar so a amostra).',
                'Execucao detalhada no plano Fase 8 - Pre-lancamento (fase-8-pre-lancamento.mm).'
            )
        }
        [pscustomobject]@{
            id = 4; nome = 'Prefacio'; estado = 'Implementado'
            valor = 'Sem prefacio de terceiro (abertura do proprio autor)'
            detalhe = @(
                'Decisao (atualizada em 13/10): manter a abertura escrita pelo proprio autor.',
                'Substitui a intencao antiga de pedir prefacio ao Prof. Alisson.',
                'Prof. Alisson Rocha Machado segue citado nos Agradecimentos (orientador da tese).',
                'Reversivel numa edicao futura.'
            )
        }
        [pscustomobject]@{
            id = 5; nome = 'Dominio'; estado = 'Implementado'
            valor = 'Sem dominio proprio; so GitHub Pages'
            detalhe = @(
                'Decisao (atualizada em 13/10): nao usar dominio proprio.',
                ('URL oficial: ' + $UrlOficial),
                'Substitui doeusinagem.com.br e o antigo ensinodoelab.com.br.',
                'Removidos: CNAME (raiz e setup), referencia no _quarto.yml e links no index.qmd.'
            )
        }
    )
}

# ------------------------------ PERSISTENCIA ------------------------------
function Ensure-Setup {
    if (-not (Test-Path $PastaSetup)) { New-Item -ItemType Directory -Path $PastaSetup -Force | Out-Null }
}

function Load-Estado {
    if (Test-Path $ArqJson) {
        $txt = [System.IO.File]::ReadAllText((Resolve-Path $ArqJson).Path, [System.Text.Encoding]::UTF8)
        return ($txt | ConvertFrom-Json)
    }
    return ([pscustomobject]@{
        fase          = '0.1'
        titulo        = 'Decisoes Editoriais Fundadoras'
        atualizada_em = ''
        decisoes      = @()
    })
}

function Save-Estado($estado) {
    Ensure-Setup
    $estado.atualizada_em = (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
    $json = $estado | ConvertTo-Json -Depth 8
    $enc  = New-Object System.Text.UTF8Encoding $false
    $path = if (Test-Path $ArqJson) { (Resolve-Path $ArqJson).Path } else { Join-Path (Get-Location) 'setup\fase-0-1-progresso.json' }
    [System.IO.File]::WriteAllText($path, $json, $enc)
}

# Dedup por id: remove a antiga antes de inserir a nova
function Register-Uma($estado, $d) {
    $nova = @($estado.decisoes | Where-Object { [int]$_.id -ne [int]$d.id })
    $nova += [pscustomobject]@{
        id          = [int]$d.id
        nome        = $d.nome
        valor       = $d.valor
        estado      = $d.estado
        detalhe     = $d.detalhe
        decidida_em = (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
    }
    $estado.decisoes = @($nova | Sort-Object { [int]$_.id })
}

# ----------------------------- DOC MARKDOWN -----------------------------
function Build-Doc($estado) {
    $nl  = "`n"
    $md  = '# Fase 0.1 - Decisoes Editoriais Fundadoras' + $nl + $nl
    $md += '**Gerado por executar-fase-0-1.ps1**' + $nl
    $md += ('Ultima atualizacao: ' + $estado.atualizada_em) + $nl
    $md += ('Decisoes registradas: ' + (@($estado.decisoes)).Count + ' de 5') + $nl + $nl
    $md += '---' + $nl + $nl
    foreach ($d in (@($estado.decisoes) | Sort-Object { [int]$_.id })) {
        $md += ('## ' + $d.id + '. ' + $d.nome + '  [' + $d.estado + ']') + $nl + $nl
        $md += ('**Decisao:** ' + $d.valor) + $nl + $nl
        foreach ($l in @($d.detalhe)) { $md += ('- ' + $l) + $nl }
        $md += $nl + ('*Registrada em ' + $d.decidida_em + '*') + $nl + $nl + '---' + $nl + $nl
    }
    $md += '## Situacao consolidada' + $nl + $nl
    $md += 'As 5 decisoes fundadoras estao FECHADAS. O trabalho agora e de execucao,' + $nl
    $md += 'conduzido pelo plano da Fase 8 - Pre-lancamento. Primeira tarefa: tirar o' + $nl
    $md += 'livro completo do site publico, deixando so a amostra (Cap 4).' + $nl
    $enc  = New-Object System.Text.UTF8Encoding $false
    $path = if (Test-Path $ArqDoc) { (Resolve-Path $ArqDoc).Path } else { Join-Path (Get-Location) 'setup\FASE_0_1_DECISOES.md' }
    [System.IO.File]::WriteAllText($path, $md, $enc)
}

# ------------------------------ DASHBOARD ------------------------------
function Show-Padrao {
    Write-Host ''
    Write-Host '  PADRAO DE PUBLICACAO (git dentro do Dropbox):' -ForegroundColor Cyan
    Write-Host '    - git config windows.appendAtomically false                          (uma vez por repo)'
    Write-Host '    - Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force   (por janela)'
    Write-Host '    - Commit sem Vim: git commit -m "assunto" -m "Co-Authored-By: ...`nClaude-Session: ..."'
    Write-Host '    - Pausar o Dropbox na bandeja antes de render/commit (evita os error 32/1224)'
}

function Show-Dashboard($estado) {
    Write-Titulo 'FASE 0.1 - Decisoes Editoriais Fundadoras'
    $n = (@($estado.decisoes)).Count
    Write-Info ('Decisoes registradas: ' + $n + ' de 5')
    Write-Info ('Atualizada: ' + $estado.atualizada_em)
    Write-Host ''
    foreach ($d in (@($estado.decisoes) | Sort-Object { [int]$_.id })) {
        Write-Host ('  [OK] ' + $d.id + '. ' + $d.nome) -ForegroundColor Green
        Write-Host ('        ' + $d.valor)
        Write-Host ('        estado: ' + $d.estado) -ForegroundColor Gray
    }
    $ids = @($estado.decisoes | ForEach-Object { [int]$_.id })
    for ($i = 1; $i -le 5; $i++) {
        if ($ids -notcontains $i) { Write-Host ('  [  ] ' + $i + '. (nao registrada)') -ForegroundColor Yellow }
    }
    Write-Host ''
    if ($n -eq 5) {
        Write-OK 'As 5 decisoes fundadoras estao FECHADAS.'
        Write-Info 'Proximo: Fase 8 - Pre-lancamento. 1a tarefa: tirar o livro completo do ar publico (deixar so a amostra).'
    } else {
        Write-Warn 'Faltam decisoes - rode .\executar-fase-0-1.ps1 (sem -Status) para gravar todas.'
    }
    Show-Padrao
    Write-Host ''
    Write-Info ('Documentacao: ' + $ArqDoc + '  (ver: Get-Content ' + $ArqDoc + ')')
}

# ------------------------------- PRINCIPAL -------------------------------
Ensure-Setup

if ($Reset) {
    $r = Read-Host 'ATENCAO: isto apaga as decisoes registradas. Confirmar? (S/N)'
    if ($r -match '^[SsYy]') {
        Remove-Item $ArqJson -ErrorAction SilentlyContinue
        Remove-Item $ArqDoc  -ErrorAction SilentlyContinue
        Write-OK 'Progresso zerado. Rode .\executar-fase-0-1.ps1 para registrar de novo.'
    } else {
        Write-Info 'Reset cancelado.'
    }
    exit 0
}

$estado = Load-Estado

if ($Status) {
    Show-Dashboard $estado
    exit 0
}

$canon = Get-Decisoes

if ($Item -gt 0) {
    $d = $canon | Where-Object { [int]$_.id -eq $Item } | Select-Object -First 1
    Register-Uma $estado $d
    Save-Estado $estado
    Build-Doc $estado
    Write-OK ('Decisao ' + $Item + ' atualizada: ' + $d.nome)
    Write-Host ('        ' + $d.valor)
    foreach ($l in @($d.detalhe)) { Write-Item $l }
    Write-Host ''
    Show-Dashboard $estado
    exit 0
}

# Sem argumentos: registra/atualiza as 5
foreach ($d in $canon) { Register-Uma $estado $d }
Save-Estado $estado
Build-Doc $estado
Write-OK 'As 5 decisoes foram registradas/atualizadas.'
Show-Dashboard $estado
