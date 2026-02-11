<#
  setup-git-and-push.ps1
  Script auxiliar para inicializar o repositório Git localmente e mostrar os comandos de push.

  Uso: Abra PowerShell na pasta do site e rode:
    .\setup-git-and-push.ps1

  O script NÃO fará push para o GitHub (não contém credenciais). Ele:
  - Verifica se o `git` está instalado
  - Inicializa o repositório se necessário
  - Configura user.name e user.email localmente
  - Adiciona arquivos e cria um commit se ainda não houver commits
  - Define a branch `main`
  - Mostra os comandos para adicionar o remoto e fazer o push
#>

Write-Host "== Setup Git — Eduardo Silva site ==`n"

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "Git não encontrado no PATH. Instale Git primeiro:" -ForegroundColor Yellow
    Write-Host "https://git-scm.com/download/win`n"
    exit 1
}

$cwd = Get-Location
Write-Host "Diretório atual: $cwd`n"

if (-not (Test-Path .git)) {
    Write-Host "Inicializando repositório git..."
    git init
} else {
    Write-Host "Repositório git já inicializado. Pulando git init."
}

Write-Host "Configurando usuário local (apenas neste repositório)..."
git config user.name "Eduardo Silva"
git config user.email "duduzx054@gmail.com"

Write-Host "Verificando existência de commits..."
$hasHead = $false
try {
    git rev-parse --verify HEAD > $null 2>&1
    if ($LASTEXITCODE -eq 0) { $hasHead = $true }
} catch { $hasHead = $false }

if (-not $hasHead) {
    Write-Host "Nenhum commit encontrado — adicionando arquivos e criando commit inicial..."
    git add .
    git commit -m "Site inicial: Eduardo Silva"
} else {
    Write-Host "Commit já existe — pulando commit inicial."
}

Write-Host "Definindo branch principal para 'main'..."
git branch -M main 2>$null

Write-Host "`nPróximo passo: adicione o remoto e faça push para o GitHub.`n" -ForegroundColor Cyan
Write-Host "Substitua <SEU_USUARIO> e <NOME_REPO> se necessário."
Write-Host "Comandos sugeridos (HTTPS):" -ForegroundColor Green
Write-Host "git remote add origin https://github.com/eduardozx/pagina-eduardo-silva.git"
Write-Host "git push -u origin main`n"

if (Get-Command gh -ErrorAction SilentlyContinue) {
    Write-Host "Você também pode criar o repositório e fazer push automaticamente com GitHub CLI:" -ForegroundColor Green
    Write-Host "gh repo create eduardozx/pagina-eduardo-silva --public --source=. --remote=origin --push`n"
}

Write-Host "Se pedir autenticação ao fazer push, forneça seu usuário GitHub e, como senha, um Personal Access Token (PAT) com permissão 'repo'.`n" -ForegroundColor Yellow
Write-Host "Script concluído. Execute os comandos acima para subir ao GitHub quando quiser." -ForegroundColor Cyan
