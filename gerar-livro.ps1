# ============================================================
# gerar-livro.ps1  -  Gera PDF + EPUB do livro e copia para fora do Dropbox
# PS 5.1 compativel - 100% ASCII - UTF-8 sem BOM
# ============================================================
#
# Resolve as armadilhas descobertas ao gerar o livro dentro do Dropbox:
#   1) Cada 'quarto render' LIMPA o _book  -> gera um formato, copia, gera o outro
#   2) 'quarto render --to pdf,epub' NAO funciona nesta versao
#   3) Dropbox trava o _book (os error 32) -> marca _book e .quarto como ignorados
#   4) (20/11) O EPUB e' gravado na RAIZ e so depois movido p/ _book; o Dropbox
#      trava o arquivo recem-criado na raiz. Agora o script SALVA o arquivo de
#      onde ele estiver (de _book OU da raiz), mesmo se o quarto reclamar do move.
#   5) (24/11) O Dropbox/indexador as vezes trava .quarto\idx bem no inicio do
#      render (clearProjectIndex) e derruba a 1a tentativa. Como o travamento e'
#      TRANSITORIO, agora cada formato e' tentado ate 3 vezes, com espera entre
#      as tentativas para o Dropbox liberar os arquivos.
#
# USO (rodar na pasta do projeto, onde este script esta):
#   .\gerar-livro.ps1               # gera PDF e EPUB (padrao) e copia p/ C:\livro_final
#   .\gerar-livro.ps1 -Formato pdf  # so o PDF
#   .\gerar-livro.ps1 -Formato epub # so o EPUB
#   .\gerar-livro.ps1 -Abrir        # abre a pasta de destino no fim
#   .\gerar-livro.ps1 -Destino "D:\saida"   # muda a pasta de destino
#   .\gerar-livro.ps1 -Tentativas 5 # muda o numero de tentativas por formato
#
# Se o PowerShell bloquear o script (nao assinado), rode antes:
#   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force

param(
    [ValidateSet('both','pdf','epub')]
    [string]$Formato = 'both',
    [string]$Destino = 'C:\livro_final',
    [int]$Tentativas = 3,
    [switch]$Abrir
)

$ErrorActionPreference = 'Stop'

# --- Localiza a raiz do projeto (pasta deste script) ---
$raiz = $PSScriptRoot
if (-not $raiz) { $raiz = (Get-Location).Path }
Set-Location $raiz

if (-not (Test-Path (Join-Path $raiz '_quarto.yml'))) {
    Write-Host "[ERRO] _quarto.yml nao encontrado em $raiz" -ForegroundColor Red
    Write-Host "       Rode este script DENTRO da pasta do projeto do livro." -ForegroundColor Red
    exit 1
}

# --- Localiza o executavel do Quarto ---
$qexe = $null
if (Get-Command quarto -ErrorAction SilentlyContinue) {
    $qexe = 'quarto'
} else {
    $cands = @(
        'C:\Program Files\Quarto\bin\quarto.exe',
        'C:\Program Files\RStudio\resources\app\bin\quarto\bin\quarto.exe'
    )
    foreach ($c in $cands) { if (Test-Path $c) { $qexe = $c; break } }
}
if (-not $qexe) {
    Write-Host "[ERRO] quarto nao encontrado (nem no PATH nem nos caminhos padrao)." -ForegroundColor Red
    exit 1
}

# --- Garante a pasta de destino ---
New-Item -ItemType Directory -Force -Path $Destino | Out-Null

# --- Diz ao Dropbox para IGNORAR _book e .quarto (resolve o os error 32) ---
function Set-DropboxIgnore($pasta) {
    try {
        New-Item -ItemType Directory -Force -Path $pasta | Out-Null
        Set-Content -Path $pasta -Stream 'com.dropbox.ignored' -Value 1 -ErrorAction Stop
    } catch {
        Write-Host ("[aviso] nao consegui marcar '" + $pasta + "' como ignorado pelo Dropbox (segue mesmo assim)") -ForegroundColor DarkYellow
    }
}
Set-DropboxIgnore (Join-Path $raiz '_book')
Set-DropboxIgnore (Join-Path $raiz '.quarto')

# --- Copia um arquivo para o destino com algumas tentativas ---
# (o Dropbox pode segurar o lock por alguns segundos apos o render)
function Copy-ComRetry($arquivo, $destino) {
    for ($i = 1; $i -le 6; $i++) {
        try {
            Copy-Item $arquivo $destino -Force -ErrorAction Stop
            return $true
        } catch {
            Start-Sleep -Seconds 2
        }
    }
    return $false
}

# --- Tenta remover o indice do projeto (.quarto\idx), melhor esforco ---
# (quando ele esta travado, o quarto falha em clearProjectIndex no inicio)
function Clear-QuartoIndex {
    $idx = Join-Path $raiz '.quarto\idx'
    if (-not (Test-Path $idx)) { return }
    try { Remove-Item $idx -Recurse -Force -ErrorAction Stop } catch { }
}

# --- Renderiza um formato (com ate N tentativas) e copia o resultado ---
function Render-Formato($fmt) {
    Write-Host ''
    Write-Host ("=== Renderizando " + $fmt.ToUpper() + " ===") -ForegroundColor Cyan

    for ($tent = 1; $tent -le $Tentativas; $tent++) {
        if ($tent -gt 1) {
            Write-Host ("[tentativa " + $tent + "/" + $Tentativas + "] aguardando o Dropbox liberar arquivos...") -ForegroundColor DarkYellow
            Clear-QuartoIndex
            Start-Sleep -Seconds 6
        }

        # Marca de tempo antes do render, para reconhecer o arquivo NOVO
        $t0 = Get-Date

        & $qexe render --to $fmt
        $rc = $LASTEXITCODE

        # Procura o .$fmt mais recente em _book E na RAIZ do projeto.
        # No EPUB, o Dropbox as vezes trava a raiz e o quarto falha SO ao mover o
        # arquivo para _book - mas o arquivo ja foi gravado na raiz, entao salvamos dali.
        $cand = @()
        $cand += Get-ChildItem (Join-Path $raiz '_book') -Filter ("*." + $fmt) -ErrorAction SilentlyContinue
        $cand += Get-ChildItem $raiz -Filter ("*." + $fmt) -ErrorAction SilentlyContinue
        $saida = $cand |
                 Where-Object { $_.LastWriteTime -ge $t0.AddSeconds(-5) } |
                 Sort-Object LastWriteTime -Descending |
                 Select-Object -First 1

        if ($saida) {
            if (-not (Copy-ComRetry $saida.FullName $Destino)) {
                Write-Host ("[ERRO] nao consegui copiar " + $saida.Name + " para " + $Destino + " (travado pelo Dropbox - feche leitores de PDF/EPUB)") -ForegroundColor Red
                return $false
            }
            # Se o arquivo ficou na RAIZ (quarto nao conseguiu mover p/ _book), tenta
            # move-lo para _book - melhor esforco, nao critico.
            $naRaiz = ($saida.DirectoryName.TrimEnd('\') -eq $raiz.TrimEnd('\'))
            if ($naRaiz) {
                $alvo = Join-Path (Join-Path $raiz '_book') $saida.Name
                for ($i = 1; $i -le 3; $i++) {
                    try { Move-Item $saida.FullName $alvo -Force -ErrorAction Stop; break }
                    catch { Start-Sleep -Seconds 2 }
                }
            }
            $mb = [math]::Round($saida.Length / 1MB, 2)
            $obs = ''
            if ($rc -ne 0) { $obs = '  (quarto reclamou do Dropbox, mas o arquivo foi gerado)' }
            Write-Host ("[OK] " + $saida.Name + "  (" + $mb + " MB)  -> " + $Destino + $obs) -ForegroundColor Green
            return $true
        }

        Write-Host ("[aviso] tentativa " + $tent + " de " + $Tentativas + " falhou (codigo " + $rc + "); sem ." + $fmt + " novo gerado") -ForegroundColor DarkYellow
    }

    Write-Host ("[ERRO] quarto render --to " + $fmt + " falhou apos " + $Tentativas + " tentativas.") -ForegroundColor Red
    Write-Host ("       O Dropbox esta travando arquivos do build. Pause a sincronizacao do Dropbox") -ForegroundColor Red
    Write-Host ("       (ou feche leitores de PDF/EPUB) e rode de novo.") -ForegroundColor Red
    return $false
}

# --- Executa conforme o formato pedido ---
$ok = $true
if ($Formato -eq 'both' -or $Formato -eq 'pdf')  { if (-not (Render-Formato 'pdf'))  { $ok = $false } }
if ($Formato -eq 'both' -or $Formato -eq 'epub') { if (-not (Render-Formato 'epub')) { $ok = $false } }

# --- Resumo ---
Write-Host ''
Write-Host ("=== Conteudo de " + $Destino + " ===") -ForegroundColor Cyan
Get-ChildItem $Destino | Where-Object { $_.Extension -in '.pdf','.epub' } |
    Select-Object Name, @{N='MB';E={[math]::Round($_.Length/1MB,2)}}, LastWriteTime |
    Format-Table -AutoSize

if ($ok) {
    Write-Host "Pronto. Suba o .pdf e o .epub desta pasta nos Anexos do Kiwify." -ForegroundColor Green
} else {
    Write-Host "Terminou com erros - veja as mensagens acima." -ForegroundColor Red
}

if ($Abrir) { Start-Process explorer.exe $Destino }
