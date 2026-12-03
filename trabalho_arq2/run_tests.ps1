# run_tests.ps1 - executar na raiz do projeto (trabalho_arq2)
# Uso: .\run_tests.ps1            (VHDL-2008, padrao)
#      .\run_tests.ps1 -Std "--std=93c"

param([string]$Std = "--std=08")

$Work = "build\work"
New-Item -ItemType Directory -Force -Path $Work | Out-Null
$fail = $false

# Ordem de analise: pacotes -> folhas -> quem as usa -> topo
$Src = @(
  "src\matrix\matrix_types.vhd",
  "src\gates\and_gate.vhd", "src\gates\or_gate.vhd", "src\gates\xor_gate.vhd",
  "src\adders\half_adder.vhd", "src\adders\full_adder.vhd",
  "src\adders\ripple_add.vhd", "src\adders\partial_bits_multiplier.vhd",
  "src\top.vhd"
)
$Tbs = @("tb_and_gate", "tb_or_gate", "tb_xor_gate",
         "tb_half_adder", "tb_full_adder", "tb_top")

ghdl -a $Std --workdir=$Work @Src
if ($LASTEXITCODE -ne 0) { Write-Host "Erro de analise no projeto" -ForegroundColor Red; exit 1 }

foreach ($name in $Tbs) {
  ghdl -a $Std --workdir=$Work "tests\$name.vhd"
  if ($LASTEXITCODE -ne 0) { $fail = $true; continue }

  ghdl -e $Std --workdir=$Work -o "$Work\$name.exe" $name
  if ($LASTEXITCODE -ne 0) { $fail = $true; continue }

  # GHDL nao muda o exit code em assertion error, entao olhamos a saida
  $out = ghdl -r $Std --workdir=$Work $name --stop-time=1ms 2>&1
  $out | ForEach-Object { Write-Host $_ }
  if (($out -join "`n") -match "assertion error|error:") {
    Write-Host ">>> FALHOU: $name" -ForegroundColor Red; $fail = $true
  } else {
    Write-Host ">>> OK: $name" -ForegroundColor Green
  }
}

if ($fail) { Write-Host "HA TESTES COM FALHA" -ForegroundColor Red; exit 1 }
else       { Write-Host "TODOS OS TESTES PASSARAM" -ForegroundColor Green }
