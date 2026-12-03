param(
    [Parameter(Mandatory)]
    [ValidateRange(1, 2147483647)]
    [int]$Numero,

    [string]$Repositorio = '.'
)

$ErrorActionPreference = 'Stop'
$registos = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'etapas.tsv')
if ($Numero -gt $registos.Count) {
    throw "A entrega contem $($registos.Count) etapas."
}
$ordem, $pasta, $arvoreAnterior, $arvoreEsperada = $registos[$Numero - 1] -split "`t"
if ([int]$ordem -ne $Numero) {
    throw 'A etapa pedida nao corresponde ao indice da entrega.'
}

$raiz = git -C $Repositorio rev-parse --show-toplevel
if ($LASTEXITCODE -ne 0) {
    throw 'Indica a pasta do teu repositorio Git.'
}

$estado = git -C $raiz status --porcelain --untracked-files=normal
if ($LASTEXITCODE -ne 0 -or $estado) {
    throw 'Guarda primeiro as alteracoes pendentes do repositorio.'
}

$arvoreAtual = git -C $raiz write-tree
if ($LASTEXITCODE -ne 0 -or $arvoreAtual -ne $arvoreAnterior) {
    throw 'O repositorio deve estar na etapa anterior. Confirma tambem core.autocrlf=false.'
}

$pastaEtapa = Join-Path $PSScriptRoot $pasta
$origem = Join-Path $pastaEtapa 'ficheiros'
$ficheiros = @(Get-ChildItem -LiteralPath $origem -File -Recurse -Force)
if ($ficheiros.Count -eq 0) {
    throw 'A pasta desta etapa nao contem os ficheiros esperados.'
}

$caminhos = foreach ($ficheiro in $ficheiros) {
    $relativo = $ficheiro.FullName.Substring($origem.Length + 1)
    $destino = Join-Path $raiz $relativo
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $destino) | Out-Null
    Copy-Item -LiteralPath $ficheiro.FullName -Destination $destino -Force
    $relativo.Replace('\', '/')
}

git -C $raiz add -- $caminhos
if ($LASTEXITCODE -ne 0) {
    throw 'O Git nao conseguiu preparar os ficheiros.'
}

$listaRemover = Join-Path $pastaEtapa 'remover.txt'
if (Test-Path -LiteralPath $listaRemover -PathType Leaf) {
    $transitorios = @(Get-Content -LiteralPath $listaRemover)
    foreach ($ficheiro in $transitorios) {
        if ($ficheiro -notmatch '^backend/src/database/migrations/001_[0-9]{2}_[a-z0-9-]+\.sql$') {
            throw 'A lista de migracoes transitorias contem um caminho inesperado.'
        }
    }

    git -C $raiz rm -- $transitorios
    if ($LASTEXITCODE -ne 0) {
        throw 'O Git nao conseguiu retirar as migracoes transitorias.'
    }
}

$arvorePreparada = git -C $raiz write-tree
if ($LASTEXITCODE -ne 0 -or $arvorePreparada -ne $arvoreEsperada) {
    throw 'Os ficheiros preparados diferem da etapa esperada. Consulta git status antes de fazer commit.'
}

git -C $raiz diff --cached --stat
Write-Output "Etapa $Numero preparada. Faz o commit com a mensagem indicada em $pasta\README.md."
