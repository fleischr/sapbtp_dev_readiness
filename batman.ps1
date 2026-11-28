[Console]::OutputEncoding = [Text.Encoding]::UTF8

Write-Host "Equipping SAP BTP Development CLIs..."

Write-Host ""
Write-Host "****************************************************" -ForegroundColor Blue
Write-Host "Phase I: Checking for Git, Node, and NPM" -ForegroundColor Blue
Write-Host "****************************************************" -ForegroundColor Blue
Write-Host ""

# Check if git is installed
if (Get-Command git -ErrorAction SilentlyContinue) {
    Write-Host "Git is installed." -ForegroundColor Green
    git --version
}
else {
    Write-Host "Git is not installed. Please install Git to proceed." -ForegroundColor Red
    exit 1
}

Write-Host ""

# Check if Node.js is installed
if (Get-Command node -ErrorAction SilentlyContinue) {
    Write-Host "Node.js is installed." -ForegroundColor Green
    node --version
}
else {
    Write-Host "Node.js is not installed. Please install node.js to proceed." -ForegroundColor Red
    exit 1
}

Write-Host ""

# Check if npm is installed
if (Get-Command npm -ErrorAction SilentlyContinue) {
    Write-Host "npm is installed." -ForegroundColor Green
}
else {
    Write-Host "npm is not installed. Please install npm to proceed." -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "****************************************************" -ForegroundColor Blue
Write-Host "Phase II: Checking and possibly adding CLIs for BTP dev available via NPM..." -ForegroundColor Blue
Write-Host "****************************************************" -ForegroundColor Blue
Write-Host ""

if (Get-Command yo -ErrorAction SilentlyContinue) {
    Write-Host "Got Yeoman? cool" 
}
else {
    Write-Host "Adding yeoman..." -ForegroundColor Magenta
    npm i -g yeoman-generator
}

Write-Host ""

if (Get-Command ui5 -ErrorAction SilentlyContinue) {
    Write-Host "Got the UI5 CLI? cool"
}
else {
    Write-Host "Adding UI5 tooling CLI..." -ForegroundColor Magenta
    npm i -g @ui5/cli
}

Write-Host ""

if (Get-Command mbt -ErrorAction SilentlyContinue) {
    Write-Host "Got MTA tools? cool"
}
else {
    Write-Host "Adding MTA tools..." -ForegroundColor Magenta
    npm i -g mbt
}

Write-Host ""

if (Get-Command abaplint -ErrorAction SilentlyContinue) {
    Write-Host "Got abaplint? cool"
}
else {
    Write-Host "Adding abaplint..." -ForegroundColor Magenta
    npm i -g @abaplint/cli
}

Write-Host ""

if (Get-Command cds -ErrorAction SilentlyContinue) {
    Write-Host "Got cap cds? very very cool"
}
else {
    Write-Host "Adding CAP CDS CLI..." -ForegroundColor Magenta
    npm i -g @sap/cds-dk
}

Write-Host ""
Write-Host "****************************************************" -ForegroundColor Blue
Write-Host "Checking status of other CLIs you should have for SAP BTP development..." -ForegroundColor Blue
Write-Host "****************************************************" -ForegroundColor Blue

Write-Host ""
Write-Host "****************************************************" -ForegroundColor Blue
Write-Host "Phase III: Checking for other CLIs and tools often needed for SAP BTP development" -ForegroundColor Blue
Write-Host "****************************************************" -ForegroundColor Blue
Write-Host ""

# Check if jq is installed for parsing commands as JSON
$jq_installed = 0
if (Get-Command jq -ErrorAction SilentlyContinue) {
    Write-Host "jq is installed" -ForegroundColor Green
    jq --version
    $jq_installed = 1
}
else {
    Write-Host "jq is not installed" -ForegroundColor Red
}

Write-Host ""

# Check if Cloud Foundry CLI is installed
$cf_installed = 0
if (Get-Command cf -ErrorAction SilentlyContinue) {
    Write-Host "Cloud Foundry CLI is installed" -ForegroundColor Green
    cf --version
    $cf_installed = 1
}
else {
    Write-Host "Cloud Foundry CLI is not installed" -ForegroundColor Red
}

Write-Host ""

# Check if the SAP BTP CLI is installed
$btpcli_installed = 0
if (Get-Command btp -ErrorAction SilentlyContinue) {
    Write-Host "SAP BTP CLI is installed." -ForegroundColor Green
    btp --version
    $btpcli_installed = 1
}
else {
    Write-Host "SAP BTP CLI is not installed." -ForegroundColor Red
}

Write-Host ""

# Check if Python is installed
$python_installed = 0
if (Get-Command py -ErrorAction SilentlyContinue) {
    Write-Host "Python is installed." -ForegroundColor Green
    py --version
    $python_installed = 1
}
elseif (Get-Command python3 -ErrorAction SilentlyContinue) {
    Write-Host "Python is installed." -ForegroundColor Green
    python3 --version
    $python_installed = 1
}
else {
    Write-Host "Python is not installed." -ForegroundColor Red
}

Write-Host ""

# Check if Python is installed
$pip_installed = 0
if (Get-Command pip -ErrorAction SilentlyContinue) {
    Write-Host "PIP is installed." -ForegroundColor Green
    pip --version
    $pip_installed = 1
}
else {
    Write-Host "PIP is not installed." -ForegroundColor Red
}

Write-Host ""

# Check if java is installed
$java_installed = 0
if (Get-Command java -ErrorAction SilentlyContinue) {
    Write-Host "Java is installed." -ForegroundColor Green
    java --version
    $java_installed = 1
}
else {
    Write-Host "Java is not installed." -ForegroundColor Red
}

Write-Host ""

$sqlite_installed = 0
if (Get-Command sqlite3 -ErrorAction SilentlyContinue) {
    Write-Host "SQLite is installed." -ForegroundColor Green
    sqlite3 --version
    $sqlite_installed = 1
}
else {
    Write-Host "SQLite is not installed." -ForegroundColor Red
}

Write-Host ""
Write-Host "****************************************************" -ForegroundColor Blue
Write-Host "Phase IV : Checking for SAP BTP tools used for Kyma, DevSecOps, IaaS, and containerized apps" -ForegroundColor Blue
Write-Host "****************************************************" -ForegroundColor Blue
Write-Host ""

# Check if openssl is installed
$openssl_installed = 0
if (Get-Command openssl -ErrorAction SilentlyContinue) {
    Write-Host "openssl is installed." -ForegroundColor Green
    openssl version
    $openssl_installed = 1
}
else {
    Write-Host "Openssl is not installed." -ForegroundColor Red
}

Write-Host ""

# Check if docker is installed
$docker_installed = 0
if (Get-Command docker -ErrorAction SilentlyContinue) {
    Write-Host "docker is installed." -ForegroundColor Green
    docker --version
    $docker_installed = 1
}
else {
    Write-Host "Docker is not installed." -ForegroundColor Red
}

Write-Host ""

$kubernetes_installed = 0
$oidclogin_installed = 0
if (Get-Command kubectl -ErrorAction SilentlyContinue) {
    Write-Host "Kubernetes is installed." -ForegroundColor Green
    kubectl version
    $kubernetes_installed = 1

    # If kubectl is installed also check if kubernetes oidc login plugin is installed (prerequiste for login to Kyma clusters)
    # We directly check the version of the oidc-login plugin as it is not a standalone command
    kubectl oidc-login --version *> $null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Kubernetes OIDC login is installed." -ForegroundColor Green
        kubectl oidc-login --version 
        $oidclogin_installed = 1
    }
    else {
        Write-Host "Kubernetes OIDC login is not installed." -ForegroundColor Red
    }
}
else {
    Write-Host "Kubernetes is not installed." -ForegroundColor Red
}

Write-Host ""

$golang_installed = 0
if (Get-Command go -ErrorAction SilentlyContinue) {
    Write-Host "Golang is installed." -ForegroundColor Green
    go version
    $golang_installed = 1
}
else {
    Write-Host "Golang is not installed." -ForegroundColor Red
}

Write-Host ""

$terraform_installed = 0
if (Get-Command terraform -ErrorAction SilentlyContinue) {
    Write-Host "Terraform is installed." -ForegroundColor Green
    terraform version
    $terraform_installed = 1
}
else {
    Write-Host "Terraform is not installed." -ForegroundColor Red
}

Write-Host ""

$btptf_installed = 0
if (Get-Command btptf -ErrorAction SilentlyContinue) {
    Write-Host "Terraform exporter for SAP BTP is installed." -ForegroundColor Green
    btptf --version
    $btptf_installed = 1
}
else {
    Write-Host "Terraform exporter for SAP BTP is not installed." -ForegroundColor Red
}

Write-Host ""

$show_batman = 0
if ("$cf_installed" -eq 1 -and "$btpcli_installed" -eq 1 -and "$python_installed" -eq 1 -and "$pip_installed" -eq 1 -and "$java_installed" -eq 1 -and "$sqlite_installed" -eq 1 -and "$jq_installed" -eq 1 ) {
    $show_batman = 1
}

$show_muscle = 0
if ( "$show_batman" -eq 1 -and "$openssl_installed" -eq 1 -and "$docker_installed" -eq 1 -and "$kubernetes_installed" -eq 1 -and "$oidclogin_installed" -eq 1 -and "$golang_installed" -eq 1 -and "$terraform_installed" -eq 1 -and "$btptf_installed" -eq 1 ) {
    $show_muscle = 1
}


if ("$show_batman" -eq 1 ) {
    Write-Host "       _,    _   _    ,_" -ForegroundColor Yellow
    Write-Host "  .o888P     Y8o8Y     Y888o." -ForegroundColor Yellow
    Write-Host " d88888      88888      88888b" -ForegroundColor Yellow
    Write-Host "d888888b_  _d88888b_  _d888888b" -ForegroundColor Yellow
    Write-Host "8888888888888888888888888888888" -ForegroundColor Yellow
    Write-Host "8888888888888888888888888888888" -ForegroundColor Yellow
    Write-Host "YJGS8P~Y888P~Y888P~Y888P~Y8888P" -ForegroundColor Yellow
    Write-Host " Y888   '8'   Y8P   '8'   888Y" -ForegroundColor Yellow
    Write-Host "  '8o          V          o8'" -ForegroundColor Yellow
    Write-Host "    `                     ` " -ForegroundColor Yellow
    Write-Host "****************************************************" -ForegroundColor Yellow
    Write-Host "Congratulations! You are now like Batman in SAP BTP development!" -ForegroundColor Yellow
    Write-Host "****************************************************" -ForegroundColor Yellow
    Write-Host ""
}


$container_muscle = @"
              ████████                          
            ██░░░░░░░░██                        
          ██░░░░░░██░░██                        
        ██░░░░░░██░░░░░░██                      
        ██░░░░░░██░░░░░░██                      
        ██░░░░░░░░██████                        
        ██░░░░░░██                              
        ██░░░░██                                
      ██░░░░░░██                                
      ██░░░░░░██                                
    ██░░░░░░░░██                                
    ██░░░░░░░░██                                
    ██░░░░░░░░██          ██████████            
  ██░░░░░░░░░░██      ████░░░░░░░░░░████        
  ██░░░░░░░░░░██    ██░░░░░░░░░░░░░░░░░░██      
  ██░░░░░░░░░░██  ██░░░░░░░░░░░░░░░░░░░░░░██    
  ██░░░░░░░░░░████░░░░░░░░░░░░░░░░░░░░░░░░░░██  
  ██░░░░░░░░░░██░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██
  ██░░░░░░░░░░██░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██
  ██░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██
  ██░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██  
  ██░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██    
██░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██████      
████████████░░░░░░░░░░░░░░██████████            
            ██████████████                    
"@

if ( "$show_muscle" -eq 1 ) {
    Write-Host "And you installed all the other Phase IV CLIs for Kubernetes, Kyma, DevSecOps, containerized apps and IaaS? You really went the extra mile. I'm impressed!" -ForegroundColor Cyan
    Write-Host ""
    Write-Host $container_muscle -ForegroundColor Cyan
}

Write-Host ""
Write-Host "****************************************************" -ForegroundColor Blue
Write-Host "Phase V: Bonus round!" -ForegroundColor Blue
Write-Host "****************************************************" -ForegroundColor Blue
Write-Host ""
    
$gcloud_exists = 0
if (Get-Command gcloud -ErrorAction SilentlyContinue) {
    $gcloud_exists = 1
    Write-Host "You got Google Cloud CLI? Nice!"
}
else {
    Write-Host "Try the Google Cloud CLI sometime :D"
}

Write-Host "~"

$aws_exists = 0
if (Get-Command aws -ErrorAction SilentlyContinue) {
    $aws_exists = 1
    Write-Host "You got AWS CLI? Nice!"
}
else {
    Write-Host "Try the AWS CLI sometime :D"
}

Write-Host "~"

$azure_exists = 0
if (Get-Command az -ErrorAction SilentlyContinue) {
    $azure_exists = 1
    Write-Host "You got Azure CLI? Nice!"
}
else {
    Write-Host "Try the Azure CLI sometime :D"
}

Write-Host "~"

$ibmcloud_exists = 0
if (Get-Command ibmcloud -ErrorAction SilentlyContinue) {
    $ibmcloud_exists = 1
    Write-Host "You got IBM Cloud CLI? Nice!"
}
else {
    Write-Host "Try the IBM Cloud CLI sometime :D"
}

Write-Host "~"

$openshift_exists = 0
if (Get-Command oc -ErrorAction SilentlyContinue) {
    $openshift_exists = 1
    Write-Host "You got Openshift? You are true cloud pro!"
}
else {
    Write-Host "Try the Red Hat Open Shift CLI sometime for cnative apps :D"
}

Write-Host "~"

$nats_exists = 0
if (Get-Command nats -ErrorAction SilentlyContinue) {
    $nats_exists = 1
}
else {
    Write-Host "Try the NATs CLI sometime for edge compute :D"
}

Write-Host "~"

$geth_exists = 0
if (Get-Command geth -ErrorAction SilentlyContinue) {
    $geth_exists = 1
    Write-Host "Whoah! you got geth? You can connect to EVM blockchains natively? cool!"
}
else {
    Write-Host "Try the Geth CLI sometime for Ethereum smart contracts/blockchain :D"
}

Write-Host "~"

$llama_exists = 0
if (Get-Command ollama -ErrorAction SilentlyContinue) {
    $llama_exists = 1
    Write-Host "Mark would to thank you for trying Llama!"
}
else {
    Write-Host "Try the Lllama CLI sometime for AI :)"
}

Write-Host "~"

$rustup_exists = 0
if (Get-Command rustup -ErrorAction SilentlyContinue) {
    $rustup_exists = 1
    Write-Host "aha. you like rust too?"
}
else {
    Write-Host "Try building in Rust someday :D"
}

Write-Host "~"

$cargo_exists = 0
if (Get-Command cargo -ErrorAction SilentlyContinue) {
    $cargo_exists = 1
    Write-Host "Glad you got cargo too. Rust is good! I'd build SAP T/5 HANA with it - but thats just my opinion"
}
else {
    Write-Host "Let me remind you again : Try building in Rust someday :D"
}

Write-Host "~"

$show_gigachad = 0
if ( "$gcloud_exists" -eq 1 -and "$aws_exists" -eq 1 -and "$azure_exists" -eq 1 -and "$ibmcloud_exists" -eq 1 -and "$openshift_exists" -eq 1 -and "$nats_exists" -eq 1 -and "$geth_exists" -eq 1 -and "$llama_exists" -eq 1 -and "$rustup_exists" -eq 1 -and "$cargo_exists" -eq 1 ) {
    $show_gigachad = 1
}
    
Write-Host ""


$gigachad = @"
██████╗ ██╗ ██████╗  █████╗  ██████╗██╗  ██╗ █████╗ ██████╗ 
██╔════╝ ██║██╔════╝ ██╔══██╗██╔════╝██║  ██║██╔══██╗██╔══██╗
██║  ███╗██║██║  ███╗███████║██║     ███████║███████║██║  ██║
██║   ██║██║██║   ██║██╔══██║██║     ██╔══██║██╔══██║██║  ██║
╚██████╔╝██║╚██████╔╝██║  ██║╚██████╗██║  ██║██║  ██║██████╔╝
╚═════╝ ╚═╝ ╚═════╝ ╚═╝  ╚═╝ ╚═════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═════╝ 
"@

if ( "$show_gigachad" -eq 1 ) {
    Write-Host "AND YOU GOT ##ALL## THE SECRET ONES TOO?!? You are a ..."
    Write-Host ""
    Write-Host "~ c e r t i f i e d ~"
    Write-Output $gigachad
    Write-Host ""
}

if ( "$show_batman" -eq 0 ) {
    Write-Host " You're almost there! There are just a few things you should check" -ForegroundColor Magenta
    Write-Host "████████ ██████  ██    ██      █████   ██████   █████  ██ ███    ██  " -ForegroundColor Magenta
    Write-Host "   ██    ██   ██  ██  ██      ██   ██ ██       ██   ██ ██ ████   ██  " -ForegroundColor Magenta
    Write-Host "   ██    ██████    ████       ███████ ██   ███ ███████ ██ ██ ██  ██  " -ForegroundColor Magenta
    Write-Host "   ██    ██   ██    ██        ██   ██ ██    ██ ██   ██ ██ ██  ██ ██  " -ForegroundColor Magenta
    Write-Host "   ██    ██   ██    ██        ██   ██  ██████  ██   ██ ██ ██   ████  " -ForegroundColor Magenta
    Write-Host ""
    Write-Host "Look up how to install:" -ForegroundColor Magenta

    if ( "$jq_installed" -eq 0 ) {
        Write-Host "Install jq"
    }

    if ( "$cf_installed" -eq 0 ) {
        Write-Host "Install the cloud foundry CLI"
    }

    if ( "$btpcli_installed" -eq 0 ) {
        Write-Host "Install the SAP BTP CLI"
    }

    if ( "$python_installed" -eq 0 ) {
        Write-Host "Install Python"
    }

    if ( "$pip_installed" -eq 0 ) {
        Write-Host "Install Pip"
    }

    if ( "$java_installed" -eq 0 ) {
        Write-Host "Install Java"
    }

    if ( "$sqlite_installed" -eq 0 ) {
        Write-Host "Install SQLite"
    }

    if ( "$openssl_installed" -eq 0 ) {
        Write-Host "Install openssl"
    }

    if ( "$docker_installed" -eq 0 ) {
        Write-Host "Install docker" 
    }

    if ( "$kubernetes_installed" -eq 0 ) {
        Write-Host "Install Kubernetes"
    }

    if ("$oidclogin_installed" -eq 0 ) {
        Write-Host "Install Kubernetes OIDC Plugin"
    } 

    if ( "$golang_installed" -eq 0 ) {
        Write-Host "Install Golang"
    }

    if ( "$terraform_installed" -eq 0 ) {
        Write-Host "Install terraform"
    }

    if ( "$btptf_installed" -eq 0 ) {
        Write-Host "Install Terraform exporter for BTP"
    }

    Write-Host "Something not showing up? Check your environment variables."
}

# ===== AI Agent Cats bonus frame (always runs) =====
Write-Host ""
Write-Host "****************************************************" -ForegroundColor Blue
Write-Host "Bonus frame: AI Agent Cats!" -ForegroundColor Blue
Write-Host "****************************************************" -ForegroundColor Blue
Write-Host ""

$claude_cat_art = @'
        \  |  /
       -- (*) --
        /  |  \
      /\_______/\
     /  o     o  \
    (  ==  ^  ==  )
     )           (
    (  (  )   (  ) )
   (__(__)___(__)__)
'@

$codex_cat_art = @'
       /\_/\
      ( o.o )
       > ^ <
    ___________
   | >_        |
   |   codex   |
   |___________|
  /_____________\
'@

$grok_cat_art = @'
   *    .    *     .
 .     _______   *
   *  / /\_/\ \     .
     | ( o.o ) |  *
  .   \ > ^ < /
       \_____/    .
   *   /|   |\  *
  .   (_|   |_)    .
'@

$gemini_cat_art = @'
   /\_/\     /\_/\
  ( o.o )   ( -.- )
   > ^ <     > ^ <
  /|   |\   /|   |\
 (_|   |_) (_|   |_)
'@

$muse_cat_art = @'
       ____
     _(____)_
      /\_/\
     ( o.o )   ,
     /> ~ <\  //
    (  muse  )/
     \______/
'@

$antigravity_cat_art = @'
      o   o
     /|\ /|\
      \ | /
       \|/
      /\_/\
     ( ^o^ )  ~ wheee!
      /> <\
     (_/ \_)
'@

$joule_cat_art = @'
    /\_/\
   ( ^.^ )
   (")_(")~
'@

$claude_cat = 0
if (Get-Command claude -ErrorAction SilentlyContinue) {
    $claude_cat = 1
    Write-Host $claude_cat_art -ForegroundColor Yellow
    Write-Host "You got Claude Code? This cat sparkles with ideas!" -ForegroundColor Yellow
}
else {
    Write-Host "Try Claude Code sometime :)"
}

Write-Host "~"

$codex_cat = 0
if (Get-Command codex -ErrorAction SilentlyContinue) {
    $codex_cat = 1
    Write-Host $codex_cat_art -ForegroundColor Green
    Write-Host "You got Codex? This cat naps on warm keyboards!" -ForegroundColor Green
}
else {
    Write-Host "Try the Codex CLI sometime :)"
}

Write-Host "~"

$grok_cat = 0
if (Get-Command grok -ErrorAction SilentlyContinue) {
    $grok_cat = 1
    Write-Host $grok_cat_art -ForegroundColor Blue
    Write-Host "You got Grok? This cat is floating in space!" -ForegroundColor Blue
}
else {
    Write-Host "Try the Grok CLI sometime :)"
}

Write-Host "~"

$gemini_cat = 0
if (Get-Command gemini -ErrorAction SilentlyContinue) {
    $gemini_cat = 1
    Write-Host $gemini_cat_art -ForegroundColor Cyan
    Write-Host "You got Gemini? Twice the kittens!" -ForegroundColor Cyan
}
else {
    Write-Host "Try the Gemini CLI sometime :)"
}

Write-Host "~"

$muse_cat = 0
if (Get-Command muse -ErrorAction SilentlyContinue) {
    $muse_cat = 1
    Write-Host $muse_cat_art -ForegroundColor White
    Write-Host "You got Muse Code? This cat is feeling inspired!" -ForegroundColor White
}
else {
    Write-Host "Try the Muse Code CLI sometime :)"
}

Write-Host "~"

$antigravity_cat = 0
if (Get-Command agy -ErrorAction SilentlyContinue) {
    $antigravity_cat = 1
    Write-Host $antigravity_cat_art -ForegroundColor Red
    Write-Host "You got Antigravity? This cat defies gravity!" -ForegroundColor Red
}
else {
    Write-Host "Try the Antigravity CLI sometime :)"
}

Write-Host "~"

# SAP Joule Studio CLI: auto-install via npm (needs Node.js 24-26)
$joule_cat = 0
$node_too_old = 0
$joule_kitten_followed = 0
if (Get-Command joule -ErrorAction SilentlyContinue) {
    $joule_cat = 1
}
else {
    $node_major = 0
    [void][int]::TryParse((node -p "process.versions.node.split('.')[0]" 2>$null), [ref]$node_major)
    if ($node_major -ge 24 -and $node_major -lt 27) {
        Write-Host "Adding SAP Joule Studio CLI..." -ForegroundColor Magenta
        npm i -g @sap/joule-studio-cli
        if (Get-Command joule -ErrorAction SilentlyContinue) {
            $joule_cat = 1
            $joule_kitten_followed = 1
        }
        else {
            Write-Host "The Joule kitten got lost on the way. Try: npm i -g @sap/joule-studio-cli" -ForegroundColor Red
        }
    }
    else {
        $node_too_old = 1
        Write-Host "Your Node.js is $(node --version), but SAP Joule Studio CLI needs Node.js 24-26." -ForegroundColor Red
        Write-Host "Please update Node.js (https://nodejs.org), then rerun to adopt this kitten!" -ForegroundColor Yellow
    }
}

if ( "$joule_cat" -eq 1 ) {
    Write-Host $joule_cat_art -ForegroundColor Magenta
    if ( "$joule_kitten_followed" -eq 1 ) {
        Write-Host "This little guy followed you home! (SAP Joule Studio CLI)" -ForegroundColor Magenta
    }
    else {
        Write-Host "Your little Joule kitten is still here, purring. (SAP Joule Studio CLI)" -ForegroundColor Magenta
    }
}

Write-Host ""

if ( "$claude_cat" -eq 1 -and "$codex_cat" -eq 1 -and "$grok_cat" -eq 1 -and "$gemini_cat" -eq 1 -and "$muse_cat" -eq 1 -and "$antigravity_cat" -eq 1 -and "$joule_cat" -eq 1 ) {
    Write-Host "You've herded ALL the AI cats!"
    Write-Host ""
    Write-Host "=^..^=  " -ForegroundColor Yellow -NoNewline
    Write-Host "=^..^=  " -ForegroundColor Green -NoNewline
    Write-Host "=^..^=  " -ForegroundColor Blue -NoNewline
    Write-Host "=^..^=  " -ForegroundColor Cyan -NoNewline
    Write-Host "=^..^=  " -ForegroundColor White -NoNewline
    Write-Host "=^..^=  " -ForegroundColor Red -NoNewline
    Write-Host "=^..^=" -ForegroundColor Magenta
    Write-Host ""
    Write-Host "~ c e r t i f i e d   c a t   h e r d e r ~"
    Write-Host ""
}

if ( "$node_too_old" -eq 1 ) {
    Write-Host "To do: Update Node.js to v24+ for SAP Joule Studio CLI" -ForegroundColor Yellow
}
