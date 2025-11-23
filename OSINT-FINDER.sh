#!/bin/bash

#############################################
#     ADVANCED EMAIL OSINT FINDER TOOL      #
#           Legal Public OSINT Only         #
#############################################

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Banner
clear
echo -e "${BLUE}"
echo "███████╗███╗   ███╗ █████╗ ██╗██╗          ██████╗ ███████╗███████╗"
echo "██╔════╝████╗ ████║██╔══██╗██║██║         ██╔════╝ ██╔════╝██╔════╝"
echo "█████╗  ██╔████╔██║███████║██║██║         ██║  ███╗█████╗  ███████╗"
echo "██╔══╝  ██║╚██╔╝██║██╔══██║██║██║         ██║   ██║██╔══╝  ╚════██║"
echo "███████╗██║ ╚═╝ ██║██║  ██║██║███████╗    ╚██████╔╝███████╗███████║"
echo "╚══════╝╚═╝     ╚═╝╚═╝  ╚═╝╚══════╝     ╚═════╝ ╚══════╝╚══════╝"
echo -e "${NC}\n"
echo -e "${YELLOW}Advanced Email OSINT Finder Tool${NC}\n"

# Menu
echo "1) Full OSINT Scan"
echo "2) Username Only Scan"
echo "3) Gravatar Check Only"
echo "4) Social Media Search Only"
echo "5) Generate HTML Report Only"
echo "6) Exit"
echo ""
read -p "Choose option: " choice

if [[ $choice -eq 6 ]]; then exit; fi

read -p "Enter target email: " email

# Validate email
if ! [[ "$email" =~ ^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$ ]]; then
    echo -e "${RED}Invalid email format!${NC}"
    exit 1
fi

username=$(echo "$email" | cut -d '@' -f1)
hash=$(echo -n "$email" | md5sum | cut -d ' ' -f1)

#############################################
### FUNCTIONS ###############################
#############################################

check_gravatar() {
echo -e "${BLUE}[+] Checking Gravatar...${NC}"
gravatar_url="https://www.gravatar.com/$hash.json"
resp=$(curl -s $gravatar_url)

if [[ $resp == *"profileUrl"* ]]; then
    echo -e "${GREEN}[+] Gravatar Found!${NC}"
else
    echo -e "${RED}[-] No Gravatar Found.${NC}"
fi
echo ""
}

check_github() {
echo -e "${BLUE}[+] Checking GitHub commits...${NC}"
gh="https://api.github.com/search/commits?q=$email"

response=$(curl -s -H "Accept: application/vnd.github.cloak-preview" "$gh")

if [[ $response == *"total_count"* ]]; then
    echo -e "${GREEN}[+] GitHub Activity Found!${NC}"
else
    echo -e "${RED}[-] No GitHub data found.${NC}"
fi
echo ""
}

search_social() {
echo -e "${BLUE}[+] Opening OSINT tabs in your browser...${NC}"
sleep 1

open_cmd="xdg-open"
command -v xdg-open >/dev/null 2>&1 || open_cmd="open"

$open_cmd "https://www.google.com/search?q=\"$email\"" 2>/dev/null
$open_cmd "https://www.google.com/search?q=\"$email\"+site:facebook.com" 2>/dev/null
$open_cmd "https://www.google.com/search?q=\"$email\"+site:instagram.com" 2>/dev/null
$open_cmd "https://www.google.com/search?q=\"$email\"+site:twitter.com" 2>/dev/null
$open_cmd "https://www.google.com/search?q=\"$email\"+site:linkedin.com" 2>/dev/null

$open_cmd "https://www.instagram.com/$username" 2>/dev/null
$open_cmd "https://www.twitter.com/$username" 2>/dev/null
$open_cmd "https://www.facebook.com/$username" 2>/dev/null
$open_cmd "https://www.github.com/$username" 2>/dev/null

echo -e "${GREEN}[+] Social OSINT search opened!${NC}\n"
}

generate_report() {
html_report="report_$(echo $email | tr '@.' '_').html"

echo -e "${BLUE}[+] Generating HTML Report...${NC}"

cat <<EOF > $html_report
<html>
<head>
<title>Email OSINT Report</title>
<style>
body { font-family: Arial; background-color: #111; color: #eee; padding: 20px; }
h1 { color: #00aaff; }
a { color: #ffaa00; }
</style>
</head>
<body>
<h1>OSINT Report for $email</h1>
<p><b>Username:</b> $username</p>
<p><b>Gravatar Hash:</b> $hash</p>

<h2>Search Links</h2>
<ul>
<li><a href="https://www.google.com/search?q='$email'">Google Search</a></li>
<li><a href="https://www.google.com/search?q='$email'+site:facebook.com">Facebook</a></li>
<li><a href="https://www.google.com/search?q='$email'+site:instagram.com">Instagram</a></li>
<li><a href="https://www.google.com/search?q='$email'+site:twitter.com">Twitter</a></li>
<li><a href="https://www.google.com/search?q='$email'+site:linkedin.com">LinkedIn</a></li>
</ul>

<h2>Username Scan</h2>
<p>https://www.instagram.com/$username</p>
<p>https://www.twitter.com/$username</p>
<p>https://www.facebook.com/$username</p>
<p>https://www.github.com/$username</p>

</body>
</html>
EOF

echo -e "${GREEN}[+] Report saved: $html_report${NC}\n"
}

#############################################
### OPTION HANDLING #########################
#############################################

case $choice in

1)
echo -e "${YELLOW}[+] Running FULL OSINT scan in parallel...${NC}"
check_gravatar &
check_github &
wait
search_social
generate_report
;;

2)
echo -e "${YELLOW}[+] Running Username Scan...${NC}"
search_social
;;

3)
check_gravatar
;;

4)
search_social
;;

5)
generate_report
;;

*)
echo -e "${RED}Invalid option!${NC}"
;;

esac
