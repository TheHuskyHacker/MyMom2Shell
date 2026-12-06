#!/bin/bash
# mymom2shell - You know who ELSE gets a reverse shell? MY MOM!
# A totally legit penetration testing tool (not really)

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

MITCH_QUOTES=(
    "You know who ELSE loves reverse shells? MY MOM!"
    "You know who ELSE does privilege escalation? MY MOM!"
    "You know who ELSE enumerates open ports? MY MOM!"
    "You know who ELSE brute forces passwords? MY MOM!"
    "You know who ELSE has a payload that's too large? MY MOM!"
    "You know who ELSE does lateral movement? MY MOM!"
    "You know who ELSE exfiltrates data after hours? MY MOM!"
    "You know who ELSE gets root on the first try? MY MOM!"
    "You know who ELSE has an insecure configuration? MY MOM!"
    "You know who ELSE does a full nmap scan? MY MOM!"
    "You know who ELSE bypasses authentication? MY MOM!"
    "You know who ELSE exploits a vulnerable service? MY MOM!"
    "You know who ELSE has weak credentials? MY MOM!"
    "You know who ELSE drops a web shell? MY MOM!"
    "You know who ELSE has an exposed admin panel? MY MOM!"
    "You know who ELSE has an unpatched kernel? MY MOM!"
    "You know who ELSE runs LinPEAS? MY MOM!"
    "You know who ELSE does pass-the-hash? MY MOM!"
    "You know who ELSE found a SUID binary? MY MOM!"
    "You know who ELSE left SSH keys lying around? MY MOM!"
)

STARLA_REACTIONS=(
    "MUSCLE MAAAAAN! That's not how you hack!"
    "Oh Muscle Man, you're so strong at cybersecurity!"
    "Mitch! Stop showing off your shells!"
)

HFG_QUOTES=(
    "I know a guy who knows a guy who knows a guy who can get you root."
    "My brother knows a CVE for that."
    "Do you even HAVE a plan, bro?"
    "Muscle Man, we should probably read the nmap output first."
    "Bro, that's not even a real IP address."
)

banner() {
    echo -e "${GREEN}"
    cat << 'BANNER'

   __  __       __  __               ___   ____  _          _ _
  |  \/  |_   _|  \/  | ___  _ __ __|__ \ / ___|| |__   ___| | |
  | |\/| | | | | |\/| |/ _ \| '_ ` _ \ / /\___ \| '_ \ / _ \ | |
  | |  | | |_| | |  | | (_) | | | | | |_|   ___) | | | |  __/ | |
  |_|  |_|\__, |_|  |_|\___/|_| |_| |_(_)  |____/|_| |_|\___|_|_|
          |___/

          "You know who ELSE has a hacking tool? MY MOM!"
                                            - Muscle Man

BANNER
    echo -e "${NC}"
    echo -e "${YELLOW}  Version: BEEF BURRITO EDITION${NC}"
    echo -e "${CYAN}  Powered by: Fives & Muscle Man Cyber Solutions LLC${NC}"
    echo -e "${RED}  WARNING: Starla approved. Skips approved. Benson NOT approved.${NC}"
    echo ""
}

random_quote() {
    echo "${MYMOM_QUOTES[RANDOM % ${#MYMOM_QUOTES[@]}]}"
}

muscle_scan() {
    local target="$1"
    echo -e "${YELLOW}[MUSCLE SCAN]${NC} Flexing on ${BOLD}$target${NC}..."
    echo ""

    local ports=(21 22 80 443 445 3389 8080 8443)
    for port in "${ports[@]}"; do
        sleep 0.3
        local roll=$((RANDOM % 3))
        if [ $roll -eq 0 ]; then
            echo -e "  ${GREEN}[OPEN]${NC}   Port $port - ${MITCH_QUOTES[RANDOM % ${#MITCH_QUOTES[@]}]}"
        elif [ $roll -eq 1 ]; then
            echo -e "  ${RED}[CLOSED]${NC} Port $port - Benson blocked this one. LAAAAAAME."
        else
            echo -e "  ${YELLOW}[FILTERED]${NC} Port $port - Skips is hiding something..."
        fi
    done

    echo ""
    echo -e "${CYAN}[HI FIVE GHOST]${NC} ${HFG_QUOTES[RANDOM % ${#HFG_QUOTES[@]}]}"
    echo ""
    echo -e "${GREEN}Scan complete! WOOOOOO!${NC}"
}

muscle_shell() {
    echo -e "${YELLOW}[REVERSE SHELL]${NC} Attempting to get a shell..."
    echo ""
    sleep 0.5
    echo -e "  Generating payload............. ${RED}FAILED${NC}"
    sleep 0.3
    echo -e "  ${CYAN}${MITCH_QUOTES[0]}${NC}"
    sleep 0.5
    echo -e "  Trying again with MORE MUSCLE.. ${RED}FAILED${NC}"
    sleep 0.3
    echo -e "  ${CYAN}\"Starla baby, hold my protein shake.\"${NC}"
    sleep 0.5
    echo -e "  Taking shirt off for power..... ${GREEN}SHIRT REMOVED${NC}"
    sleep 0.3
    echo -e "  Flexing at the firewall........ ${GREEN}FIREWALL INTIMIDATED${NC}"
    sleep 0.5
    echo -e "  Shell obtained!................ ${GREEN}WOOOOOO!${NC}"
    echo ""
    echo -e "${GREEN}[STARLA]${NC} ${STARLA_REACTIONS[RANDOM % ${#STARLA_REACTIONS[@]}]}"
    echo ""
    echo -e "${RED}Just kidding. No shell. This script doesn't do anything real.${NC}"
    echo -e "${RED}But you know who DOES get a real shell? MY MOM!${NC}"
}

muscle_privesc() {
    echo -e "${YELLOW}[PRIVESC]${NC} Enumerating privilege escalation vectors..."
    echo ""

    local checks=(
        "Checking for SUID binaries.......... Found: /usr/bin/my_mom (owned by root)"
        "Checking sudo -l.................... User may run 'flexing' as ALL"
        "Checking cron jobs.................. */5 * * * * root /opt/wing_night.sh"
        "Checking /etc/passwd................ muscle_man:x:1337:1337:WOOOO:/home/muscle_man:/bin/bash"
        "Checking writable paths............. /tmp/prank_on_benson/ is world-writable"
        "Checking kernel version............. 4.20.69-muscle (vulnerable to CVE-MY-MOM)"
        "Checking for passwords in files..... Found: starla_love_note.txt (password: BurritosForever)"
        "Checking Docker socket.............. muscle_man is in the 'docker' group (WOOOO!)"
        "Checking for screen sessions........ Found: mordecai_and_rigby_slacking_off"
    )

    for check in "${checks[@]}"; do
        sleep 0.4
        echo -e "  ${GREEN}[+]${NC} $check"
    done

    echo ""
    echo -e "${CYAN}[HI FIVE GHOST]${NC} ${HFG_QUOTES[RANDOM % ${#HFG_QUOTES[@]}]}"
    echo ""
    echo -e "${YELLOW}Recommended exploit: Take your shirt off and run CVE-MY-MOM${NC}"
}

muscle_wisdom() {
    echo -e "${BOLD}${CYAN}"
    echo "  ╔══════════════════════════════════════════════════════════╗"
    echo "  ║          MUSCLE MAN'S HACKING WISDOM                    ║"
    echo "  ╠══════════════════════════════════════════════════════════╣"
    echo "  ║                                                          ║"
    echo "  ║  1. Always take your shirt off before hacking            ║"
    echo "  ║  2. If Benson catches you, blame Mordecai               ║"
    echo "  ║  3. Starla thinks you're cool no matter what             ║"
    echo "  ║  4. HFG always has your back (literally, he floats)      ║"
    echo "  ║  5. Every exploit is better with a burrito               ║"
    echo "  ║  6. If nmap fails, try flexing harder                    ║"
    echo "  ║  7. Real hackers bring their own hot dogs                ║"
    echo "  ║  8. Pops would call it 'jolly good penetration testing'  ║"
    echo "  ║  9. Never hack on an empty stomach                       ║"
    echo "  ║ 10. When in doubt: MY MOM!                               ║"
    echo "  ║                                                          ║"
    echo "  ╚══════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

muscle_loot() {
    echo -e "${YELLOW}[LOOT]${NC} Post-exploitation loot dump:"
    echo ""
    echo -e "  ${GREEN}/root/flag.txt:${NC}        WOOOOOO{y0u_kn0w_wh0_3ls3_g0t_r00t}"
    echo -e "  ${GREEN}/home/benson/.ssh/:${NC}    id_rsa (Benson is SO getting fired)"
    echo -e "  ${GREEN}/opt/park_secrets/:${NC}    mordecai_diary.txt (he likes Margaret AND CJ?!)"
    echo -e "  ${GREEN}/var/spool/cron/:${NC}      pops_tea_schedule.crontab (Jolly good!)"
    echo -e "  ${GREEN}/tmp/.hidden/:${NC}         rigby_search_history.txt (mostly 'how to be taller')"
    echo -e "  ${GREEN}/root/recipes/:${NC}        wing_night_sauce.txt (THE SACRED TEXTS)"
    echo -e "  ${GREEN}/etc/shadow:${NC}           skips:YOURENOTREADYFORTHIS:19000:0:99999:7:::"
    echo ""
    echo -e "${RED}[MUSCLE MAN]${NC} \"LADIES! Who wants to see me swing this loot around?\""
    echo -e "${GREEN}[STARLA]${NC} \"Muscle Man you are SO good at hacking!\""
    echo -e "${CYAN}[HFG]${NC} \"...can we just go get tacos?\""
}

MYMOM_QUOTES=("${MITCH_QUOTES[@]}")

usage() {
    echo -e "${BOLD}Usage:${NC} $0 <command> [target]"
    echo ""
    echo -e "${BOLD}Commands:${NC}"
    echo -e "  ${GREEN}scan${NC}      <target>  Muscle scan a target (not really)"
    echo -e "  ${GREEN}shell${NC}              Get a reverse shell (absolutely not)"
    echo -e "  ${GREEN}privesc${NC}            Enumerate privesc vectors (fake ones)"
    echo -e "  ${GREEN}wisdom${NC}             Muscle Man's hacking commandments"
    echo -e "  ${GREEN}loot${NC}               Show post-exploitation findings (made up)"
    echo -e "  ${GREEN}quote${NC}              Random Muscle Man wisdom"
    echo -e "  ${GREEN}wooo${NC}               WOOOOOOOO!"
    echo ""
    echo -e "${RED}DISCLAIMER: This tool does absolutely nothing real.${NC}"
    echo -e "${RED}It's just MY MOM jokes. That's it. That's the tool.${NC}"
    echo -e "${CYAN}You know who ELSE has a useless hacking tool? MY MOM!${NC}"
}

wooo() {
    echo -e "${GREEN}${BOLD}"
    echo "  W   W  OOO   OOO   OOO   OOO   OOO   OOO  !!! "
    echo "  W   W O   O O   O O   O O   O O   O O   O  !!! "
    echo "  W W W O   O O   O O   O O   O O   O O   O  !!! "
    echo "  W W W O   O O   O O   O O   O O   O O   O      "
    echo "   W W   OOO   OOO   OOO   OOO   OOO   OOO   !!! "
    echo ""
    echo "  *takes shirt off and swings it around*"
    echo -e "${NC}"
}

# --- Main ---
banner

case "${1:-}" in
    scan)
        if [ -z "${2:-}" ]; then
            echo -e "${RED}Bro, scan WHAT? Give me a target!${NC}"
            echo -e "${CYAN}You know who ELSE forgets the target? MY MOM!${NC}"
            exit 1
        fi
        muscle_scan "$2"
        ;;
    shell)
        muscle_shell
        ;;
    privesc)
        muscle_privesc
        ;;
    wisdom)
        muscle_wisdom
        ;;
    loot)
        muscle_loot
        ;;
    quote)
        echo -e "${CYAN}${MITCH_QUOTES[RANDOM % ${#MITCH_QUOTES[@]}]}${NC}"
        ;;
    wooo|woo|WOOO|WOOOO)
        wooo
        ;;
    *)
        usage
        ;;
esac
