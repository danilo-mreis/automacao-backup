# ============================================================
#  Backup Automático — Danilo Machado Reis
#  Copia as pastas importantes do usuário para uma pasta de
#  backup com data, gera registro (log) do que foi copiado
#  e avisa se algo falhar.
#  Uso: clique com o botão direito > Executar com o PowerShell
# ============================================================

# Pastas que serão copiadas (edite se quiser outras)
$origens = @(
    "$env:USERPROFILE\Documents",
    "$env:USERPROFILE\Pictures",
    "$env:USERPROFILE\Desktop"
)

# Destino: pasta "Backup" com a data de hoje
$data = Get-Date -Format "yyyy-MM-dd"
$destinoBase = Join-Path $env:USERPROFILE "Backup\$data"
$arquivoLog  = Join-Path $destinoBase "registro-backup.txt"

New-Item -ItemType Directory -Force -Path $destinoBase | Out-Null

function Registrar($mensagem) {
    $linha = "[$(Get-Date -Format 'HH:mm:ss')] $mensagem"
    Write-Host $linha
    Add-Content -Path $arquivoLog -Value $linha
}

Registrar "Iniciando backup para: $destinoBase"
$totalArquivos = 0
$falhas = 0

foreach ($origem in $origens) {
    if (-not (Test-Path $origem)) {
        Registrar "AVISO: pasta não encontrada, pulando: $origem"
        continue
    }

    $nomePasta = Split-Path $origem -Leaf
    $destino = Join-Path $destinoBase $nomePasta
    Registrar "Copiando $nomePasta..."

    try {
        Copy-Item -Path $origem -Destination $destino -Recurse -Force -ErrorAction Stop
        $qtd = (Get-ChildItem $destino -Recurse -File).Count
        $totalArquivos += $qtd
        Registrar "OK: $nomePasta copiada ($qtd arquivos)"
    }
    catch {
        $falhas++
        Registrar "ERRO ao copiar $nomePasta : $($_.Exception.Message)"
    }
}

# Tamanho total do backup
$tamanhoMB = [math]::Round(
    (Get-ChildItem $destinoBase -Recurse -File | Measure-Object Length -Sum).Sum / 1MB, 1)

Registrar "Backup concluído: $totalArquivos arquivos, $tamanhoMB MB, $falhas falha(s)."
Registrar "Registro salvo em: $arquivoLog"

if ($falhas -gt 0) {
    Write-Host "ATENÇÃO: houve $falhas falha(s). Confira o registro." -ForegroundColor Yellow
} else {
    Write-Host "Backup feito com sucesso!" -ForegroundColor Green
}

Read-Host "Pressione ENTER para fechar"
