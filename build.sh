#!/bin/sh
set -eu
: "${CA65:=ca65}" "${LD65:=ld65}" "${NES_OUT:=build}"
BUILD_DIR=$NES_OUT
SHIFT_CHECK=0
verified=0
PROGRAMS=
while [ $# -gt 0 ]; do
  case $1 in
    -h|--help) echo "Usage: $0 [--build-dir DIR] [--shift-check] [PROGRAM...]"; exit 0 ;;
    --build-dir) [ $# -ge 2 ] || { echo "--build-dir needs DIR" >&2; exit 2; }; BUILD_DIR=$2; shift ;;
    --shift-check) SHIFT_CHECK=1 ;;
    --) shift; PROGRAMS="$*"; break ;;
    -*) echo "unknown option: $1" >&2; exit 2 ;;
    *) PROGRAMS="$PROGRAMS $1" ;;
  esac
  shift
done
NES_OUT=$BUILD_DIR
want() { [ -z "$PROGRAMS" ] && return 0; for p in $PROGRAMS; do [ "$p" = "$1" ] && return 0; done; return 1; }
mkdir -p "$NES_OUT"
if want 'USA' ; then
"$CA65" -t none --cpu 6502 -I . --bin-include-dir . -I 'include' --bin-include-dir 'include' -I 'src' --bin-include-dir 'src' -D VERSION_US=1 -o "$NES_OUT/USA.o" link/USA.s
"$LD65" -D VERSION_US=1 -C link/USA.cfg -o "$NES_OUT/USA.prg" "$NES_OUT/USA.o"
{
  length=$(wc -c < "$NES_OUT/USA.prg")
  if [ "$length" -eq 131088 ]; then
    head -c 16 "$NES_OUT/USA.prg"
    first=17
    header_origin=ld65_output_prefix
  elif [ "$length" -eq 131072 ]; then
    printf '\116\105\123\032\010\000\160\010\020\000\000\007\000\000\000\001'
    first=1
    header_origin=projection_literal
  else
    echo 'Unexpected ld65 output size for USA' >&2
    exit 1
  fi
  tail -c +$first "$NES_OUT/USA.prg"
} > "$NES_OUT/USA.nes"
(cd "$NES_OUT" && printf '%s\n' '1cb316770b2127666b412034a508f8209c1f1520a2bf751fea8fb300628cd91d  USA.nes' | sha256sum -c -)
verified=$((verified + 1))
if [ "$SHIFT_CHECK" -eq 1 ]; then
  for _seg in 'BANK0' 'BANK1' 'BANK2' 'BANK3'; do
    _tmp="$NES_OUT/.shift-USA-$_seg.$$"
    printf '.segment "%s"\n.byte 0\n.include "%s"\n' "$_seg" 'link/USA.s' > "$_tmp.s"
    "$CA65" -t none --cpu 6502 -I . --bin-include-dir . -I 'include' --bin-include-dir 'include' -I 'src' --bin-include-dir 'src' -D VERSION_US=1 -o "$_tmp.o" "$_tmp.s"
    "$LD65" -D VERSION_US=1 -C 'link/USA.cfg' -o "$_tmp.prg" "$_tmp.o"
    rm -f "$_tmp.s" "$_tmp.o" "$_tmp.prg"
  done
fi
if [ -n "${NES_HEADER_RECEIPTS:-}" ]; then
  printf '%s\t%s\n' 'USA' "$header_origin" >> "$NES_HEADER_RECEIPTS"
fi
fi
if want 'EUROPE' ; then
"$CA65" -t none --cpu 6502 -I . --bin-include-dir . -I 'include' --bin-include-dir 'include' -I 'src' --bin-include-dir 'src' -D VERSION_EU=1 -o "$NES_OUT/EUROPE.o" link/EUROPE.s
"$LD65" -D VERSION_EU=1 -C link/EUROPE.cfg -o "$NES_OUT/EUROPE.prg" "$NES_OUT/EUROPE.o"
{
  length=$(wc -c < "$NES_OUT/EUROPE.prg")
  if [ "$length" -eq 131088 ]; then
    head -c 16 "$NES_OUT/EUROPE.prg"
    first=17
    header_origin=ld65_output_prefix
  elif [ "$length" -eq 131072 ]; then
    printf '\116\105\123\032\010\000\160\010\040\000\000\007\001\000\000\001'
    first=1
    header_origin=projection_literal
  else
    echo 'Unexpected ld65 output size for EUROPE' >&2
    exit 1
  fi
  tail -c +$first "$NES_OUT/EUROPE.prg"
} > "$NES_OUT/EUROPE.nes"
(cd "$NES_OUT" && printf '%s\n' '745ae21fda204bf921a10e4e61a8104b12b0b72f3d989f17727694600421d06c  EUROPE.nes' | sha256sum -c -)
verified=$((verified + 1))
if [ "$SHIFT_CHECK" -eq 1 ]; then
  for _seg in 'BANK0' 'BANK1' 'BANK2' 'BANK3'; do
    _tmp="$NES_OUT/.shift-EUROPE-$_seg.$$"
    printf '.segment "%s"\n.byte 0\n.include "%s"\n' "$_seg" 'link/EUROPE.s' > "$_tmp.s"
    "$CA65" -t none --cpu 6502 -I . --bin-include-dir . -I 'include' --bin-include-dir 'include' -I 'src' --bin-include-dir 'src' -D VERSION_EU=1 -o "$_tmp.o" "$_tmp.s"
    "$LD65" -D VERSION_EU=1 -C 'link/EUROPE.cfg' -o "$_tmp.prg" "$_tmp.o"
    rm -f "$_tmp.s" "$_tmp.o" "$_tmp.prg"
  done
fi
if [ -n "${NES_HEADER_RECEIPTS:-}" ]; then
  printf '%s\t%s\n' 'EUROPE' "$header_origin" >> "$NES_HEADER_RECEIPTS"
fi
fi
echo "Verified $verified executable(s) cleanly."
