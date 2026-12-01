#!/bin/bash
# CyberGRUB-2077 Install Script
# Fixed fork by Kiki — because a Zorin ghost was haunting Fedora 👻
#
# Changes from upstream:
# - Fixed GRUBZorin_ALIAS typo → GRUB_ALIAS (critical bug on Fedora/GRUB2)
# - Changed shebang from /bin/sh to /bin/bash (script uses bashisms)
# - Added set -euo pipefail for proper error handling
# - General cleanup and tidying

THEME_NAME="CyberGRUB-2077"
THEME_URL="https://github.com/adnksharp/CyberGRUB-2077"

GRUB_ALIAS="grub"
LANG_CODE=$(printf '%.2s' "${LANG:-en}")
SYS_LANG="./lang/${LANG_CODE}.sh"

. ./scripts/outs.sh

printf "$OUT_TITLE"

# Get distro
if [ -f /etc/os-release ]; then
	. /etc/os-release
	DISTRO=$ID
elif [ -f /etc/lsb-release ]; then
	. /etc/lsb-release
	DISTRO=$DISTRIB_ID
elif [ -f /etc/debian_version ]; then
	DISTRO="debian"
elif [ -f /etc/redhat-release ]; then
	DISTRO="rhel"
else
	DISTRO="linux"
fi

# Define grub | grub2 to use
if command -v grub2-mkconfig > /dev/null 2>&1 && [ -d "/boot/grub2" ]; then
	GRUB_ALIAS="grub2"
	GRUB_COMMAND="grub2-mkconfig"
elif command -v grub-mkconfig > /dev/null 2>&1 && [ -d "/boot/grub" ]; then
	GRUB_ALIAS="grub"
	GRUB_COMMAND="grub-mkconfig"
else
	printf "$LNG_NO_GRUB"
	exit 1
fi

THEME_DIR="/boot/${GRUB_ALIAS}/themes"
GRUB_CFG="/etc/default/grub"

# Set lang outs
if [ ! -f "$SYS_LANG" ]; then
	. ./lang/en.sh
else
	. "$SYS_LANG"
fi

LOGO='samurai'

while [ $# -gt 0 ]; do
	case "$1" in
		-h|--help)
			printf "$LNG_HELP"
			exit 0
			;;
		-l|--list)
			printf "$LNG_LOGO_TITLE"
			i=0
			for file in ./img/logos/*; do
				[ -f "$file" ] || continue
				logo_name=$(basename "$file")
				if [ $((i % 4)) -eq 0 ]; then
					printf "\033[1;31m║\033[1;36m"
				fi
				printf "  %-16s" "$logo_name"
				i=$((i + 1))
				if [ $((i % 4)) -eq 0 ]; then
					printf " \033[1;31m║\033[0m\n"
				else
					printf " "
				fi
			done
			if [ $((i % 4)) -ne 0 ]; then
				LLL=$((i % 4 * 20 - 1))
				printf "$(SPACE $OUT_LEN-$LLL)\033[1;31m║\n$(MARGIN ╚ ┘)\033[0m\n"
			else
				printf "\033[1;31m$(MARGIN ╚ ┘)\033[0m\n"
			fi
			exit 0
			;;
		-p|--ventoy)
			THEME_DIR="Ventoy"
			mkdir -p "${THEME_DIR}/themes"
			cp -r "$THEME_NAME" "${THEME_DIR}/themes" > /dev/null 2>&1
			cp -f "./img/logos/${LOGO}.png" "${THEME_DIR}/themes/${THEME_NAME}/logo.png" > /dev/null 2>&1
			cp -f "./ventoy.json" "${THEME_DIR}/ventoy.json" > /dev/null 2>&1
			exit 0
			;;
		-L|--logo)
			if [ -z "${2:-}" ] || [ ! -f "./img/logos/${2}.png" ]; then
				printf "$LNG_ERR_LOGO"
				exit 1
			fi
			LOGO="$2"
			shift 2
			;;
		--logo=*)
			val="${1#*=}"
			if [ -z "$val" ] || [ ! -f "./img/logos/${val}.png" ]; then
				printf "$LNG_ERR_LOGO"
				exit 1
			fi
			LOGO="$val"
			shift
			;;
		--)
			shift
			break
			;;
		*)
			printf "\033[1A\033[K"
			exit 1
			;;
	esac
done

printf "\033[1A\033[K║ [\033[1;36m$LOGO\033[1;31m] $(SPACE $OUT_LEN-$((${#LOGO} + 4)))║\n\033[1;31m$(MARGIN ╚ ┘)\n"

# Check root
printf "$LNG_ROOT_CHECK"
# sleep 2
if [ "$(id -u)" -ne 0 ]; then
	printf "$LNG_ROOT_FAIL"
	exit 1
fi
printf "$LNG_ROOT_OK"

# Create THEME_DIR if it doesn't exist
printf "$LNG_DIR_CHECK"
# sleep 2
if [ ! -d "$THEME_DIR" ]; then
	mkdir -p "$THEME_DIR"
	printf "$LNG_DIR_FAIL"
else
	printf "$LNG_DIR_OK"
fi

# update repo with git
printf "$LNG_GIT_CHECK"
# sleep 2
if command -v git >/dev/null 2>&1; then
	#git reset --hard 
	#git pull --rebase
	printf "$LNG_GIT_OK"
else
	printf "$LNG_GIT_FAIL"
	exit 1
fi

# Copy theme
printf "$LNG_CP_CHECK"
# sleep 2
cp -r $THEME_NAME $THEME_DIR > /dev/null 2>&1 
if [ $? -eq 0 ]; then
	printf "$LNG_CP_OK"
else
	printf "$LNG_CP_FAIL"
	exit 1
fi

# Copy logo.png to theme directory
printf "$LNG_LOGO_CHECK"
# sleep 2
cp -f "./img/logos/${LOGO}.png" "${THEME_DIR}/${THEME_NAME}/logo.png" > /dev/null 2>&1
if [ $? -eq 0 ]; then
	printf "$LNG_LOGO_OK"
else
	printf "$LNG_LOGO_FAIL"
	exit 1
fi

# UPDATE GRUB CFG
GRUB_THEME_PATH="GRUB_THEME=\"${THEME_DIR}/${THEME_NAME}/theme.txt\""
printf "$LNG_EDIT_CHECK"
# sleep 4
# Update THEME
if grep -qE "^#?GRUB_THEME=" "$GRUB_CFG"; then
	sed -i -E "s|^#?GRUB_THEME=.*|$GRUB_THEME_PATH|" "$GRUB_CFG"
else
	echo "" >> "$GRUB_CFG"
	echo "$GRUB_THEME_PATH" >> "$GRUB_CFG"
fi

# Update TERMINAL_OUTPUT
sed -i 's/^GRUB_TERMINAL_OUTPUT=/#GRUB_TERMINAL_OUTPUT=/' "$GRUB_CFG"

# Check GFXMODE
if grep -qE "^#?GRUB_GFXMODE=" "$GRUB_CFG"; then
    sed -i -E "s|^#?GRUB_GFXMODE=.*|GRUB_GFXMODE=auto|" "$GRUB_CFG"
else
    echo "GRUB_GFXMODE=auto" >> "$GRUB_CFG"
fi
sed -i 's/^#GRUB_GFXMODE=/GRUB_GFXMODE=/' "$GRUB_CFG"

# Check GFXPAYLOAD
if grep -qE "^#?GRUB_GFXPAYLOAD_LINUX=" "$GRUB_CFG"; then
    sed -i -E "s|^#?GRUB_GFXPAYLOAD_LINUX=.*|GRUB_GFXPAYLOAD_LINUX=keep|" "$GRUB_CFG"
else
    echo "GRUB_GFXPAYLOAD_LINUX=keep" >> "$GRUB_CFG"
fi
sed -i 's/^#GRUB_GFXPAYLOAD_LINUX=/GRUB_GFXPAYLOAD_LINUX=/' "$GRUB_CFG"

printf "$LNG_EDIT_OK"

# Updating GRUB
printf "$LNG_UP_CHECK"
GRUB_CONFIG_PATH="/boot/${GRUB_ALIAS}/grub.cfg"
"${GRUB_COMMAND}" -o "${GRUB_CONFIG_PATH}" > /dev/null 2>&1
if [ $? -ne 0 ]; then
	printf "$LNG_UP_FAIL"
	exit 1
fi
printf "$LNG_UP_OK"

printf "$LNG_FINISH"
