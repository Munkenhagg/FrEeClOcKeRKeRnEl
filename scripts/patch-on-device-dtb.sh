#!/data/data/com.termux/files/usr/bin/bash
# usage: sudo bash ~/dtbtool/dtbtool.sh [flash|restore]   (no arg = dry run)
export PATH=/data/data/com.termux/files/usr/bin:$PATH
SD="$(dirname "$(realpath "$0")")"
D="${SD}/../dtb-gpu-patch"
PART="/dev/block/by-name/dtb"
NODE="/mali@18500000"
MODE="$1"
cd $D || exit 1
. ./gpu.conf
[ -f stock_dtb.img ] || { echo "no stock_dtb.img in $D. Please provide the stock DTB image there"; exit 1; }

SZ=$((0x$(xxd -s 32 -l 4 -p stock_dtb.img)))
tail -c +65 stock_dtb.img | head -c $SZ > stock.dtb
echo "stock gpu_max_clock (hex, original should be ab630): $(fdtget -t x stock.dtb $NODE gpu_max_clock)"

set -- $(fdtget -t x stock.dtb $NODE gpu_dvfs_table)
h() {
	printf %x $1;
}
NEW="$(h $MAXCLK) $(h $TOP_DOWN) $(h $TOP_UP) $4 $5 $6 $7 $(h $BIGCLK) $9 $(h $NEXT_DOWN) $(h $NEXT_UP) ${@:12}"
cp stock.dtb patched.dtb
fdtput -t x patched.dtb $NODE gpu_dvfs_table $NEW
fdtput -t x patched.dtb $NODE gpu_max_clock $(h $MAXCLK)
fdtput -t x patched.dtb $NODE gpu_max_clock_limit $(h $MAXCLK)
PSZ=$(stat -c %s patched.dtb)
[ $PSZ -le $SZ ] || { echo "patched dtb too big for the slot"; exit 1; }
dtc -I dtb -O dts -o stock.dts stock.dtb 2>/dev/null
dtc -I dtb -O dts -o patched.dts patched.dtb 2>/dev/null
echo "changed lines: $(diff stock.dts patched.dts | grep -c '^[<>]')  (want 6 with the default config)"

{ head -c 64 stock_dtb.img; cat patched.dtb; head -c $((SZ-PSZ)) /dev/zero; tail -c +$((SZ+65)) stock_dtb.img; } > out_dtb.img
echo "out_dtb.img $(stat -c %s out_dtb.img) bytes, stock_dtb.img $(stat -c %s stock_dtb.img) bytes"

IMG=out_dtb.img
[ "$MODE" = restore ] && IMG=stock_dtb.img
[ "$MODE" = flash ] || [ "$MODE" = restore ] || { echo "dry run only. add 'flash' to write"; exit 0; }

[ "$(xxd -l 4 -p $PART)" = d7b7ab1e ] || { echo "partition isn't a dt_table image, aborting"; exit 1; }
dd if=$PART of=before_flash_$(date +%s).img bs=4M 2>/dev/null
dd if=$IMG of=$PART bs=4M conv=fsync 2>/dev/null
sync
dd if=$PART of=rb.img bs=4M 2>/dev/null
cmp -n $(stat -c %s $IMG) rb.img $IMG && echo FLASHED_OK

