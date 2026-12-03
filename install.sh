#!/bin/sh
# CyberGRUB-2077 Install Script

THEME_NAME="CyberGRUB-2077"
THEME_URL="https://github.com/adnksharp/CyberGRUB-2077"

GRUB_ALIAS="grub"
LANG_CODE=$(printf '%.2s' "${LANG:-en}")
SYS_LANG="./lang/${LANG_CODE}.sh"

. ./scripts/outs.sh

apply_scale_and_assets() {
	DEST_DIR="$1"

	if [ "$SCALE" = "x1" ]; then
		LOGO_SRC="./img/logos/${LOGO}.png"
		LABEL_SRC="./assets/img/label.png"
	else
		LOGO_SRC="./img/logos_${SCALE}/${LOGO}.png"
		LABEL_SRC="./assets/img/label_${SCALE}.png"
	fi

	cp -f "$LOGO_SRC" "${DEST_DIR}/logo.png" > /dev/null 2>&1 || return 1
	cp -f "$LABEL_SRC" "${DEST_DIR}/label.png" > /dev/null 2>&1 || return 1

	[ "$SCALE" = "x1" ] && return 0

	case "$SCALE" in
		x0.5)
			T_FONT="Terminus (TTF) Regular 8"
			F_TITLE="Rajdhani Regular 16"; F_SUB="Rajdhani Regular 9"
			F_ITEM="Rajdhani Regular 12";  ICON_S=14; ITEM_H=24; ITEM_P=4; ITEM_IS=6; ITEM_SP=4
			PB_H=14; F_PB="Rajdhani Regular 9"
			LBL_T=86; LBL_L=235; T_H=101
			V_F="Rajdhani Regular 12"; V_L=228; V_T=80
			S_F="Rajdhani Regular 12"; S_L=202; S_T=55
			HB_L=222; HB_T=30; HB_H=12; F_HB="Rajdhani Regular 9"
			W1=62; W2=55; W3=46; W4=50
			;;
		x1.3)
			T_FONT="Terminus (TTF) Regular 20"
			F_TITLE="Rajdhani Regular 42"; F_SUB="Rajdhani Regular 24"
			F_ITEM="Rajdhani Regular 32";  ICON_S=36; ITEM_H=64; ITEM_P=10; ITEM_IS=16; ITEM_SP=10
			PB_H=32; F_PB="Rajdhani Regular 24"
			LBL_T=216; LBL_L=625; T_H=262
			V_F="Rajdhani Regular 32"; V_L=605; V_T=200
			S_F="Rajdhani Regular 32"; S_L=538; S_T=133
			HB_L=592; HB_T=68; HB_H=26; F_HB="Rajdhani Regular 24"
			W1=166; W2=146; W3=122; W4=133
			;;
		x2)
			T_FONT="Terminus (TTF) Regular 32"
			F_TITLE="Rajdhani Regular 64"; F_SUB="Rajdhani Regular 32"
			F_ITEM="Rajdhani Regular 42";  ICON_S=56; ITEM_H=96; ITEM_P=16; ITEM_IS=24; ITEM_SP=16
			PB_H=48; F_PB="Rajdhani Regular 32"
			LBL_T=324; LBL_L=940; T_H=404
			V_F="Rajdhani Regular 42"; V_L=910; V_T=300
			S_F="Rajdhani Regular 42"; S_L=810; S_T=200
			HB_L=890; HB_T=102; HB_H=40; F_HB="Rajdhani Regular 32"
			W1=250; W2=220; W3=184; W4=200
			;;
	esac

	sed -i \
		-e "5s|.*|terminal-font: \"${T_FONT}\"|" \
		-e "9s|.*|terminal-height: \"90%-${T_H}\"|" \
		-e "14s|.*|\tfont = \"${F_TITLE}\"|" \
		-e "24s|.*|\tfont = \"${F_TITLE}\"|" \
		-e "34s|.*|\tfont = \"${F_SUB}\"|" \
		-e "55s|.*|\titem_font = \"${F_ITEM}\"|" \
		-e "57s|.*|\tselected_item_font = \"${F_ITEM}\"|" \
		-e "59s|.*|\ticon_width = ${ICON_S}|" \
		-e "60s|.*|\ticon_height = ${ICON_S}|" \
		-e "61s|.*|\titem_height = ${ITEM_H}|" \
		-e "62s|.*|\titem_padding = ${ITEM_P}|" \
		-e "63s|.*|\titem_icon_space = ${ITEM_IS}|" \
		-e "64s|.*|\titem_spacing = ${ITEM_SP}|" \
		-e "72s|.*|\ttop = 100%-${PB_H}|" \
		-e "74s|.*|\theight = ${PB_H}|" \
		-e "77s|.*|\tfont = \"${F_PB}\"|" \
		-e "87s|.*|\ttop = 100%-${LBL_T}|" \
		-e "88s|.*|\tleft = 98%-${LBL_L}|" \
		-e "92s|.*|\tfont = \"${V_F}\"|" \
		-e "93s|.*|\tleft = 98%-${V_L}|" \
		-e "94s|.*|\ttop = 100%-${V_T}|" \
		-e "100s|.*|\tfont = \"${S_F}\"|" \
		-e "101s|.*|\tleft = 98%-${S_L}|" \
		-e "102s|.*|\ttop = 100%-${S_T}|" \
		-e "108s|.*|\tleft = 98%-${HB_L}|" \
		-e "109s|.*|\ttop = 100%-${HB_T}|" \
		-e "110s|.*|\theight = ${HB_H}|" \
		-e "113s|.*|\t\tfont = \"${F_HB}\"|" \
		-e "114s|.*|\t\twidth = ${W1}|" \
		-e "121s|.*|\t\tfont = \"${F_HB}\"|" \
		-e "122s|.*|\t\twidth = ${W2}|" \
		-e "129s|.*|\t\tfont = \"${F_HB}\"|" \
		-e "130s|.*|\t\twidth = ${W3}|" \
		-e "137s|.*|\t\tfont = \"${F_HB}\"|" \
		-e "138s|.*|\t\twidth = ${W4}|" \
		"${DEST_DIR}/theme.txt"
}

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
SCALE='x1'
CUSTOM_RES=''
VENTOY=0

while [ $# -gt 0 ]; do
	case "$1" in
		-h|--help)
			printf "$LNG_HELP"
			exit 0
			;;
		-l|--list)
			printf "$LNG_LOGO_TITLE"
			i=0
			for file in ./img/logos/*.png; do
				[ -f "$file" ] || continue
				logo_name=$(basename "$file" .png)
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
			VENTOY=1
			shift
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
		-x0.5|-x1|-x1.3|-x2)
			SCALE="${1#-}"
			shift
			;;
		[0-9]*x[0-9]*)
			CUSTOM_RES="$1"
			HEIGHT="${1#*x}"
			if [ "$HEIGHT" -le 600 ] 2>/dev/null; then
				SCALE="x0.5"
			elif [ "$HEIGHT" -le 1080 ] 2>/dev/null; then
				SCALE="x1"
			elif [ "$HEIGHT" -le 1600 ] 2>/dev/null; then
				SCALE="x1.3"
			else
				SCALE="x2"
			fi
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

if [ "$VENTOY" -eq 1 ]; then
	rm -rf "Ventoy/themes/${THEME_NAME}"
	mkdir -p "Ventoy/themes"
	cp -r "$THEME_NAME" "Ventoy/themes" > /dev/null 2>&1
	if ! apply_scale_and_assets "Ventoy/themes/${THEME_NAME}"; then
		printf "$LNG_LOGO_FAIL"
		exit 1
	fi
	sed -i "s|@GRUB_TITLE@|CYBERGRUB 2077|g" "Ventoy/themes/${THEME_NAME}/theme.txt"
	cp -f "./ventoy.json" "Ventoy/ventoy.json" > /dev/null 2>&1
	exit 0
fi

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
if apply_scale_and_assets "${THEME_DIR}/${THEME_NAME}"; then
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
if [ -n "$CUSTOM_RES" ]; then
	if grep -qE "^[[:space:]]*#?GRUB_GFXMODE=" "$GRUB_CFG"; then
		sed -i -E "s|^[[:space:]]*#?GRUB_GFXMODE=.*|GRUB_GFXMODE=${CUSTOM_RES},auto|" "$GRUB_CFG"
	else
		echo "GRUB_GFXMODE=${CUSTOM_RES},auto" >> "$GRUB_CFG"
	fi
elif ! grep -qE "^[[:space:]]*GRUB_GFXMODE=" "$GRUB_CFG"; then
	if grep -qE "^[[:space:]]*#GRUB_GFXMODE=" "$GRUB_CFG"; then
		sed -i -E "s|^[[:space:]]*#GRUB_GFXMODE=.*|GRUB_GFXMODE=auto|" "$GRUB_CFG"
	else
		echo "GRUB_GFXMODE=auto" >> "$GRUB_CFG"
	fi
fi

# Check GFXPAYLOAD
if ! grep -qE "^[[:space:]]*GRUB_GFXPAYLOAD_LINUX=" "$GRUB_CFG"; then
	if grep -qE "^[[:space:]]*#GRUB_GFXPAYLOAD_LINUX=" "$GRUB_CFG"; then
		sed -i -E "s|^[[:space:]]*#GRUB_GFXPAYLOAD_LINUX=.*|GRUB_GFXPAYLOAD_LINUX=keep|" "$GRUB_CFG"
	else
		echo "GRUB_GFXPAYLOAD_LINUX=keep" >> "$GRUB_CFG"
	fi
fi
printf "$LNG_EDIT_OK"

# Add GRUB Title Update
{
	printf '#!/bin/sh\n'
	printf 'SAVED_LANG="%s"\n' "${LANG:-}"
	printf 'SAVED_CODE="%s"\n' "$LANG_CODE"
	cat << 'EOF'
THEME_TXT="/boot/grub/themes/CyberGRUB-2077/theme.txt"
[ -d "/boot/grub2/themes/CyberGRUB-2077" ] && THEME_TXT="/boot/grub2/themes/CyberGRUB-2077/theme.txt"

if [ -f "$THEME_TXT" ]; then
	VER=$(grub-mkconfig --version 2>/dev/null || grub2-mkconfig --version 2>/dev/null)
	VER=$(printf '%s' "$VER" | grep -oE '[0-9]+\.[0-9]+(\.[0-9]+)?' | head -n 1)
	[ -z "$VER" ] && exit 0

	BASE_STR="GNU GRUB  version %s"
	RAW="$BASE_STR"
	if command -v gettext >/dev/null 2>&1; then
		TRANSLATED=$(LANG="$SAVED_LANG" TEXTDOMAIN=grub gettext "$BASE_STR" 2>/dev/null)
		[ -n "$TRANSLATED" ] && RAW="$TRANSLATED"
	fi

	if [ "$RAW" = "$BASE_STR" ] && [ "$SAVED_CODE" != "en" ]; then
		case "$SAVED_CODE" in
			es) RAW="GNU GRUB  versión %s" ;;
			pt) RAW="GNU GRUB  versão %s" ;;
			ru) RAW="GNU GRUB  версия %s" ;;
		esac
	fi

	TITLE=$(printf "$RAW" "$VER")
	sed -i -E "s|(text[[:space:]]*=[[:space:]]*\")[^\"]*(\".*# CYBERGRUB_TITLE)|\1${TITLE}\2|g" "$THEME_TXT" >/dev/null 2>&1
fi
EOF
} > /etc/grub.d/99_cybergrub_title
chmod +x /etc/grub.d/99_cybergrub_title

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
