# Ultimate Bug Bounty Recon & Vulnerability Discovery Toolkit

An advanced all-in-one **Bash automation framework** for bug bounty hunting.  
It combines top recon, subdomain enumeration, content discovery, vulnerability scanning, and exploitation-ready checks — from asset discovery to finding real security flaws.

---

## 🚀 Features

- **Full Target Recon** (Passive + Active)
- **Subdomain Enumeration** (Multiple sources & permutations)
- **DNS & IP Mapping**
- **HTTP Probing & Screenshotting**
- **Content Discovery**
- **Parameter Discovery**
- **Vulnerability Scanning** (XSS, SQLi, SSRF, RCE, etc.)
- **Port Scanning**
- **Cloud Bucket Hunting**
- **Wayback & JS Analysis**
- **Automation of Reporting Data**

---

## 📦 Tools Integrated

| Category | Tools |
|----------|-------|
| **Subdomain Enumeration** | `subfinder`, `assetfinder`, `amass`, `findomain` |
| **Permutations & Wordlists** | `dnsgen`, `shuffleDNS`, `massdns` |
| **HTTP Probing & Screenshots** | `httpx`, `aquatone`, `gowitness` |
| **DNS Resolution** | `dnsx`, `massdns` |
| **Port Scanning** | `naabu`, `nmap` |
| **Content Discovery** | `ffuf`, `dirsearch`, `feroxbuster` |
| **Parameter Discovery** | `paramspider`, `waybackurls`, `gau`, `katana` |
| **JavaScript Analysis** | `linkfinder`, `jsbeautifier`, `subjs` |
| **Vulnerability Scanners** | `nuclei`, `dalfox`, `XSStrike`, `sqlmap` |
| **Cloud Bucket Enumeration** | `S3Scanner`, `CloudBrute` |
| **Automation Helpers** | `jq`, `anew`, `xargs`, `tee` |

---

## 🔧 Installation

Run the setup script to install all required tools:

```bash
git clone https://github.com/prakashchand72/Ultimate-Recon-V2
cd ultimate-recon
chmod +x setup.sh
./setup.sh
```
## Usage
Single Domain
```
./ultimate_recon.sh -d example.com
```
## List of Domains
```
./ultimate_recon.sh -l domains.txt
```

## Passive Only Mode
```
./ultimate_recon.sh -d example.com --passive
```
## Active Mode (Aggressive Scanning)
```
./ultimate_recon.sh -d example.com --active
```
## 📂 Output
All results are stored in:
```
/results/TARGET/
  ├── subdomains.txt
  ├── resolved.txt
  ├── live.txt
  ├── screenshots/
  ├── vuln_reports/
  └── params.txt
```
