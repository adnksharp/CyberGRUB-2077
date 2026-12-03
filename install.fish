#!/usr/bin/env fish
# CyberGRUB-2077 Install Script

set THEME_NAME "CyberGRUB-2077"
set THEME_URL "https://github.com/adnksharp/CyberGRUB-2077"

set GRUB_ALIAS "grub"
set LANG_CODE (string sub -l 2 -- (set -q LANG; and echo $LANG; or echo "en"))
set SYS_LANG "./lang/$LANG_CODE.fish"

source ./scripts/outs.fish

function apply_scale_and_assets
	set DEST_DIR $argv[1]

	if test "$SCALE" = "x1"
		set LOGO_SRC "./img/logos/$LOGO.png"
		set LABEL_SRC "./assets/img/label.png"
	else
		set LOGO_SRC "./img/logos_$SCALE/$LOGO.png"
		set LABEL_SRC "./assets/img/label_$SCALE.png"
	end

	cp -f "$LOGO_SRC" "$DEST_DIR/logo.png" > /dev/null 2>&1; or return 1
	cp -f "$LABEL_SRC" "$DEST_DIR/label.png" > /dev/null 2>&1; or return 1

	if test "$SCALE" = "x1"
		return 0
	end

	switch $SCALE
		case x0.5
			set T_FONT "Terminus (TTF) Regular 8"
			set F_TITLE "Rajdhani Regular 16"; set F_SUB "Rajdhani Regular 9"
			set F_ITEM "Rajdhani Regular 12";  set ICON_S 14; set ITEM_H 24; set ITEM_P 4; set ITEM_IS 6; set ITEM_SP 4
			set PB_H 14; set F_PB "Rajdhani Regular 9"
			set LBL_T 86; set LBL_L 235; set T_H 101
			set V_F "Rajdhani Regular 12"; set V_L 228; set V_T 80
			set S_F "Rajdhani Regular 12"; set S_L 202; set S_T 55
			set HB_L 222; set HB_T 30; set HB_H 12; set F_HB "Rajdhani Regular 9"
			set W1 62; set W2 55; set W3 46; set W4 50
		case x1.3
			set T_FONT "Terminus (TTF) Regular 20"
			set F_TITLE "Rajdhani Regular 42"; set F_SUB "Rajdhani Regular 24"
			set F_ITEM "Rajdhani Regular 32";  set ICON_S 36; set ITEM_H 64; set ITEM_P 10; set ITEM_IS 16; set ITEM_SP 10
			set PB_H 32; set F_PB "Rajdhani Regular 24"
			set LBL_T 216; set LBL_L 625; set T_H 262
			set V_F "Rajdhani Regular 32"; set V_L 605; set V_T 200
			set S_F "Rajdhani Regular 32"; set S_L 538; set S_T 133
			set HB_L 592; set HB_T 68; set HB_H 26; set F_HB "Rajdhani Regular 24"
			set W1 166; set W2 146; set W3 122; set W4 133
		case x2
			set T_FONT "Terminus (TTF) Regular 32"
			set F_TITLE "Rajdhani Regular 64"; set F_SUB "Rajdhani Regular 32"
			set F_ITEM "Rajdhani Regular 42";  set ICON_S 56; set ITEM_H 96; set ITEM_P 16; set ITEM_IS 24; set ITEM_SP 16
			set PB_H 48; set F_PB "Rajdhani Regular 32"
			set LBL_T 324; set LBL_L 940; set T_H 404
			set V_F "Rajdhani Regular 42"; set V_L 910; set V_T 300
			set S_F "Rajdhani Regular 42"; set S_L 810; set S_T 200
			set HB_L 890; set HB_T 102; set HB_H 40; set F_HB "Rajdhani Regular 32"
			set W1 250; set W2 220; set W3 184; set W4 200
	end

	sed -i \
		-e "5s|.*|terminal-font: \"$T_FONT\"|" \
		-e "9s|.*|terminal-height: \"90%-$T_H\"|" \
		-e "14s|.*|\tfont = \"$F_TITLE\"|" \
		-e "24s|.*|\tfont = \"$F_TITLE\"|" \
		-e "34s|.*|\tfont = \"$F_SUB\"|" \
		-e "55s|.*|\titem_font = \"$F_ITEM\"|" \
		-e "57s|.*|\tselected_item_font = \"$F_ITEM\"|" \
		-e "59s|.*|\ticon_width = $ICON_S|" \
		-e "60s|.*|\ticon_height = $ICON_S|" \
		-e "61s|.*|\titem_height = $ITEM_H|" \
		-e "62s|.*|\titem_padding = $ITEM_P|" \
		-e "63s|.*|\titem_icon_space = $ITEM_IS|" \
		-e "64s|.*|\titem_spacing = $ITEM_SP|" \
		-e "72s|.*|\ttop = 100%-$PB_H|" \
		-e "74s|.*|\theight = $PB_H|" \
		-e "77s|.*|\tfont = \"$F_PB\"|" \
		-e "87s|.*|\ttop = 100%-$LBL_T|" \
		-e "88s|.*|\tleft = 98%-$LBL_L|" \
		-e "92s|.*|\tfont = \"$V_F\"|" \
		-e "93s|.*|\tleft = 98%-$V_L|" \
		-e "94s|.*|\ttop = 100%-$V_T|" \
		-e "100s|.*|\tfont = \"$S_F\"|" \
		-e "101s|.*|\tleft = 98%-$S_L|" \
		-e "102s|.*|\ttop = 100%-$S_T|" \
		-e "108s|.*|\tleft = 98%-$HB_L|" \
		-e "109s|.*|\ttop = 100%-$HB_T|" \
		-e "110s|.*|\theight = $HB_H|" \
		-e "113s|.*|\t\tfont = \"$F_HB\"|" \
		-e "114s|.*|\t\twidth = $W1|" \
		-e "121s|.*|\t\tfont = \"$F_HB\"|" \
		-e "122s|.*|\t\twidth = $W2|" \
		-e "129s|.*|\t\tfont = \"$F_HB\"|" \
		-e "130s|.*|\t\twidth = $W3|" \
		-e "137s|.*|\t\tfont = \"$F_HB\"|" \
		-e "138s|.*|\t\twidth = $W4|" \
		"$DEST_DIR/theme.txt"
end

printf "$OUT_TITLE"

# Get distro
if test -f /etc/os-release
	set DISTRO (grep -E '^ID=' /etc/os-release | cut -d '=' -f 2 | tr -d '"')
else if test -f /etc/lsb-release
	set DISTRO (grep -E '^DISTRIB_ID=' /etc/lsb-release | cut -d '=' -f 2 | tr -d '"' | tr '[:upper:]' '[:lower:]')
else if test -f /etc/debian_version
	set DISTRO "debian"
else if test -f /etc/redhat-release
	set DISTRO "rhel"
else
	set DISTRO "linux"
end

# Define grub | grub2 to use
if command -q grub2-mkconfig; and test -d "/boot/grub2"
	set GRUB_ALIAS "grub2"
	set GRUB_COMMAND "grub2-mkconfig"
else if command -q grub-mkconfig; and test -d "/boot/grub"
	set GRUB_ALIAS "grub"
	set GRUB_COMMAND "grub-mkconfig"
else
	printf "$LNG_NO_GRUB"
	exit 1
end

set THEME_DIR "/boot/$GRUB_ALIAS/themes"
set GRUB_CFG "/etc/default/grub"

# Set lang outs
if not test -f "$SYS_LANG"
	source ./lang/en.fish
else
	source "$SYS_LANG"
end

set LOGO "samurai"
set SCALE "x1"
set CUSTOM_RES ""
set VENTOY 0

# Parse standard flags and leave scale/resolution arguments in $argv
argparse -i 'h/help' 'p/ventoy' 'l/list' 'L/logo=' -- $argv
or exit 1

if set -ql _flag_h
	printf "$LNG_HELP"
	exit 0
end

if set -ql _flag_l
	set LOGOS (find ./img/logos -maxdepth 1 -type f -name "*.png" | string replace --regex '\.png$' '' | string replace --regex '.*/' '' | sort)
	printf "$LNG_LOGO_TITLE"

	set i 0
	for logo in $LOGOS
		set i (math "$i + 1")
		set z (math "($i - 1) % 4")
		if test "$z" -eq 0
			printf "\e[1;31m║\e[1;36m"
		end
		printf "  %-16s" "$logo"
		set y (math "$i % 4")
		if test "$y" -eq 0
			printf " \e[1;31m║\e[0m\n"
		else
			printf " "
		end
	end

	if test (math "$i % 4") -ne 0
		set LLL (math "($i % 4) * 20 - 1")
		printf "%s\e[1;31m║\n" (SPACE (math "$OUT_LEN - $LLL"))
	end
	printf "\e[1;31m%s\e[0m\n" (MARGIN '╚' '┘')
	exit 0
end

if set -ql _flag_p
	set VENTOY 1
end

if set -ql _flag_L
	if not test -f "./img/logos/$_flag_L.png"
		printf "$LNG_ERR_LOGO"
		exit 1
	end
	set LOGO "$_flag_L"
end

# Parse remaining scale or resolution arguments
for arg in $argv
	switch $arg
		case -x0.5 -x1 -x1.3 -x2
			set SCALE (string sub -s 2 -- "$arg")
		case '*'
			if string match -rq '^[0-9]+x[0-9]+$' -- "$arg"
				set CUSTOM_RES "$arg"
				set HEIGHT (string split 'x' -- "$arg")[2]
				if test "$HEIGHT" -le 600
					set SCALE "x0.5"
				else if test "$HEIGHT" -le 1080
					set SCALE "x1"
				else if test "$HEIGHT" -le 1600
					set SCALE "x1.3"
				else
					set SCALE "x2"
				end
			else
				printf "\033[1A\033[K"
				exit 1
			end
	end
end

set z (string length "$LOGO")
printf "\033[1A\033[K║ [\e[1;36m%s\e[1;31m] %s║\n\e[1;31m%s\e[0m\n" "$LOGO" (SPACE (math "$OUT_LEN - ($z + 4)")) (MARGIN '╚' '┘')

if test "$VENTOY" -eq 1
	rm -rf "Ventoy/themes/$THEME_NAME"
	mkdir -p "Ventoy/themes"
	cp -r "$THEME_NAME" "Ventoy/themes" > /dev/null 2>&1
	if not apply_scale_and_assets "Ventoy/themes/$THEME_NAME"
		printf "$LNG_LOGO_FAIL"
		exit 1
	end
	sed -i "s|@GRUB_TITLE@|CYBERGRUB 2077|g" "Ventoy/themes/$THEME_NAME/theme.txt"
	cp -f "./ventoy.json" "Ventoy/ventoy.json" > /dev/null 2>&1
	exit 0
end

# Check root
printf "$LNG_ROOT_CHECK"
# sleep 2
if test (id -u) -ne 0
	printf "$LNG_ROOT_FAIL"
	exit 1
end
printf "$LNG_ROOT_OK"

# Create THEME_DIR if it doesn't exist
printf "$LNG_DIR_CHECK"
# sleep 2
if not test -d "$THEME_DIR"
	mkdir -p "$THEME_DIR"
	printf "$LNG_DIR_FAIL"
else
	printf "$LNG_DIR_OK"
end

# Update repo with git
printf "$LNG_GIT_CHECK"
# sleep 2
if command -q git
	# git reset --hard
	# git pull --rebase
	printf "$LNG_GIT_OK"
else
	printf "$LNG_GIT_FAIL"
	exit 1
end

# Copy theme
printf "$LNG_CP_CHECK"
# sleep 2
cp -r $THEME_NAME $THEME_DIR > /dev/null 2>&1
if test $status -ne 0
	printf "$LNG_CP_FAIL"
	exit 1
end
printf "$LNG_CP_OK"

# Copy logo.png and apply scale
printf "$LNG_LOGO_CHECK"
if apply_scale_and_assets "$THEME_DIR/$THEME_NAME"
	printf "$LNG_LOGO_OK"
else
	printf "$LNG_LOGO_FAIL"
	exit 1
end

# UPDATE GRUB CFG
set -l GRUB_THEME_PATH "GRUB_THEME=\"$THEME_DIR/$THEME_NAME/theme.txt\""
printf "$LNG_EDIT_CHECK"
# sleep 4
if grep -qE "^#?GRUB_THEME=" "$GRUB_CFG"
	sed -i -E "s|^#?GRUB_THEME=.*|$GRUB_THEME_PATH|" "$GRUB_CFG"
else
	echo "" >> "$GRUB_CFG"
	echo "$GRUB_THEME_PATH" >> "$GRUB_CFG"
end

# Update TERMINAL_OUTPUT
sed -i 's/^GRUB_TERMINAL_OUTPUT=/#GRUB_TERMINAL_OUTPUT=/' "$GRUB_CFG"

# Check GFXMODE
if test -n "$CUSTOM_RES"
	if grep -qE "^[[:space:]]*#?GRUB_GFXMODE=" "$GRUB_CFG"
		sed -i -E "s|^[[:space:]]*#?GRUB_GFXMODE=.*|GRUB_GFXMODE=$CUSTOM_RES,auto|" "$GRUB_CFG"
	else
		echo "GRUB_GFXMODE=$CUSTOM_RES,auto" >> "$GRUB_CFG"
	end
else if not grep -qE "^[[:space:]]*GRUB_GFXMODE=" "$GRUB_CFG"
	if grep -qE "^[[:space:]]*#GRUB_GFXMODE=" "$GRUB_CFG"
		sed -i -E "s|^[[:space:]]*#GRUB_GFXMODE=.*|GRUB_GFXMODE=auto|" "$GRUB_CFG"
	else
		echo "GRUB_GFXMODE=auto" >> "$GRUB_CFG"
	end
end

# Check GFXPAYLOAD
if not grep -qE "^[[:space:]]*GRUB_GFXPAYLOAD_LINUX=" "$GRUB_CFG"
	if grep -qE "^[[:space:]]*#GRUB_GFXPAYLOAD_LINUX=" "$GRUB_CFG"
		sed -i -E "s|^[[:space:]]*#GRUB_GFXPAYLOAD_LINUX=.*|GRUB_GFXPAYLOAD_LINUX=keep|" "$GRUB_CFG"
	else
		echo "GRUB_GFXPAYLOAD_LINUX=keep" >> "$GRUB_CFG"
	end
end
printf "$LNG_EDIT_OK"

# Add GRUB Title Update
set -l SAVED_LANG (set -q LANG; and echo $LANG; or echo "")
printf '%s\n' \
	'#!/bin/sh' \
	"SAVED_LANG=\"$SAVED_LANG\"" \
	"SAVED_CODE=\"$LANG_CODE\"" \
	'THEME_TXT="/boot/grub/themes/CyberGRUB-2077/theme.txt"' \
	'[ -d "/boot/grub2/themes/CyberGRUB-2077" ] && THEME_TXT="/boot/grub2/themes/CyberGRUB-2077/theme.txt"' \
	'' \
	'if [ -f "$THEME_TXT" ]; then' \
	'	VER=$(grub-mkconfig --version 2>/dev/null || grub2-mkconfig --version 2>/dev/null)' \
	'	VER=$(printf "%s" "$VER" | grep -oE "[0-9]+\.[0-9]+(\.[0-9]+)?" | head -n 1)' \
	'	[ -z "$VER" ] && exit 0' \
	'' \
	'	BASE_STR="GNU GRUB  version %s"' \
	'	RAW="$BASE_STR"' \
	'	if command -v gettext >/dev/null 2>&1; then' \
	'		TRANSLATED=$(LANG="$SAVED_LANG" TEXTDOMAIN=grub gettext "$BASE_STR" 2>/dev/null)' \
	'		[ -n "$TRANSLATED" ] && RAW="$TRANSLATED"' \
	'	fi' \
	'' \
	'	if [ "$RAW" = "$BASE_STR" ] && [ "$SAVED_CODE" != "en" ]; then' \
	'		case "$SAVED_CODE" in' \
	'			es) RAW="GNU GRUB  versión %s" ;;' \
	'			pt) RAW="GNU GRUB  versão %s" ;;' \
	'			ru) RAW="GNU GRUB  версия %s" ;;' \
	'		esac' \
	'	fi' \
	'' \
	'	TITLE=$(printf "$RAW" "$VER")' \
	'	sed -i -E "s|(text[[:space:]]*=[[:space:]]*\")[^\"]*(\".*# CYBERGRUB_TITLE)|\1${TITLE}\2|g" "$THEME_TXT" >/dev/null 2>&1' \
	'fi' > /etc/grub.d/99_cybergrub_title
chmod +x /etc/grub.d/99_cybergrub_title

# Update GRUB
printf "$LNG_UP_CHECK"
set GRUB_CONFIG_PATH "/boot/$GRUB_ALIAS/grub.cfg"
$GRUB_COMMAND -o "$GRUB_CONFIG_PATH" > /dev/null 2>&1
if test $status -ne 0
	printf "$LNG_UP_FAIL"
	exit 1
end
printf "$LNG_UP_OK"

printf "$LNG_FINISH"
