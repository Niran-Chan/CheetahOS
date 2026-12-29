echo "Using QEMU for simulation. Modify qemu type accordingly if having issues"
OS="$(uname -s)"
ARCH="$(uname -m)"

ACCEL="tcg"
CPU="max"
QEMU_BIN="qemu-system-x86_64"

echo "========== HOST DETAILS =========="
echo "OS: $OS"
echo "ARCH: $ARCH"
echo "=================================="
case "$OS" in
	Linux*)
		if [ -w /dev/kvm ]; then
			ACCEL="kvm"
     	 		CPU="host"
        	fi
esac

if [ "$ARCH" = "arm64" ] || [ "$ARCH" = "aarch64" ]; then
  QEMU_BIN="qemu-system-aarch64"
  ARCH="arm64"
fi

IMAGE_PATH="./linux-6.18.71-build/$ARCH/boot/Image"
echo "Launching with $QEMU_BIN (accel=$ACCEL, cpu=$CPU)..."
$QEMU_BIN -machine virt -accel "$ACCEL" -cpu "$CPU" -initrd "./initramfs_build/initramfs.cpio.gz" -m 2G -kernel $IMAGE_PATH -append "panic=-1" -no-reboot -nographic

echo "EXITED"
