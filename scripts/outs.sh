OUT_LEN=76

# Use:
#$(MARGIN x x) for x════════...x
#$(SPACE n) for            ...
MARGIN()
{
	BORDER=$1
	CHAR="═"
	i=0
	while [ "$i" -lt "$OUT_LEN" ]; do
		BORDER="$BORDER$CHAR"
		i=$((i + 1))
	done
	printf '%s%s\n' "$BORDER" "$2"
}

SPACE()
{
	OUT=""
	LIMIT=$(($1))
	i=0
	while [ "$i" -lt "$LIMIT" ]; do
		OUT="$OUT "
		i=$((i + 1))
	done
	printf '%s' "$OUT"
}

OUT_TITLE="\033[1;31m$(MARGIN ╔ ╗)\n║ \033[3;31mCyberGRUB 2077\033[0;31m\033[1;31m$(SPACE $OUT_LEN-15 )║\n\033[1;31m$(MARGIN ╚ ┘)\n"
