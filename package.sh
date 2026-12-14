#!/bin/env bash
set -e
OUTDIR="$1"
if [ -z "$OUTDIR" ]; then
	echo "Please provide a path to the tree containing the compiled kernel image. this script does not compile for you."
	exit 1
fi

ZIPNAME="AnyKernel-FrEeClOcKeRKeRnEl.zip"

echo "Which device build codename is this for? Please use lowercase. (Mismatch will cause errors)"
read -r codename
cp "$OUTDIR/arch/arm64/boot/Image" "AnyKernel/Image"
sed -i "/device.name1=.*/c\device.name1=$codename" "AnyKernel/anykernel.sh"
cd AnyKernel
zip -r9 "$ZIPNAME" * -x '.git*' 'README.md*'
mv "$ZIPNAME" ..
rm -f Image
echo "Kernel zip ready at $ZIPNAME"
