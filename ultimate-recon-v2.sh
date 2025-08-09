#!/bin/bash
# setup.sh - Bug Bounty Recon & Vulnerability Tools Installer
# Safe for authorized bug bounty use only.

set -e

# ANSI Colors
GREEN="\033[0;32m"
YELLOW="\033[1;33m"
RED="\033[0;31m"
NC="\033[0m"

echo -e "${GREEN}[*] Updating system...${NC}"
sudo apt update -y && sudo apt upgrade -y

# Function to check and install a tool
install_tool() {
    local tool=$1
    local install_cmd=$2
    if ! command -v $tool &>/dev/null; then
        echo -e "${YELLOW}[!] $tool not found. Installing...${NC}"
        eval $install_cmd
        echo -e "${GREEN}[+] Installed $tool${NC}"
    else
        echo -e "${GREEN}[✓] $tool is already installed${NC}"
    fi
}

# Basic essentials
install_tool "git" "sudo apt install -y git"
install_tool "curl" "sudo apt install -y curl"
install_tool "wget" "sudo apt install -y wget"
install_tool "jq" "sudo apt install -y jq"
install_tool "python3" "sudo apt install -y python3 python3-pip"
install_tool "go" "sudo apt install -y golang"

# Recon tools
install_tool "amass" "sudo snap install amass"
install_tool "subfinder" "go install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest"
install_tool "assetfinder" "go install github.com/tomnomnom/assetfinder@latest"
install_tool "findomain" "wget https://github.com/findomain/findomain/releases/latest/download/findomain-linux.zip -O /tmp/findomain.zip && unzip /tmp/findomain.zip -d /tmp && sudo mv /tmp/findomain /usr/local/bin/findomain && sudo chmod +x /usr/local/bin/findomain"
install_tool "httprobe" "go install github.com/tomnomnom/httprobe@latest"
install_tool "httpx" "go install github.com/projectdiscovery/httpx/cmd/httpx@latest"
install_tool "nuclei" "go install github.com/projectdiscovery/nuclei/v2/cmd/nuclei@latest"
install_tool "waybackurls" "go install github.com/tomnomnom/waybackurls@latest"
install_tool "gau" "go install github.com/lc/gau/v2/cmd/gau@latest"
install_tool "gf" "go install github.com/tomnomnom/gf@latest && mkdir -p ~/.gf && git clone https://github.com/1ndianl33t/Gf-Patterns ~/.gf"
install_tool "dalfox" "go install github.com/hahwul/dalfox/v2@latest"
install_tool "kxss" "go install github.com/tomnomnom/hacks/kxss@latest"

# Vulnerability scanners
install_tool "sqlmap" "sudo apt install -y sqlmap"
install_tool "wpscan" "sudo apt install -y wpscan"
install_tool "nikto" "sudo apt install -y nikto"
install_tool "dirsearch" "git clone https://github.com/maurosoria/dirsearch.git ~/tools/dirsearch"
install_tool "ffuf" "go install github.com/ffuf/ffuf@latest"

# Wordlists
if [ ! -d "~/wordlists" ]; then
    echo -e "${YELLOW}[!] Downloading SecLists...${NC}"
    git clone https://github.com/danielmiessler/SecLists.git ~/wordlists/SecLists
fi

# Nuclei templates
echo -e "${GREEN}[*] Updating Nuclei templates...${NC}"
nuclei -update-templates || true

echo -e "${GREEN}[✓] All tools installed and updated.${NC}"
echo -e "${GREEN}You are ready for authorized bug bounty recon!${NC}"
