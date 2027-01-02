

if [ -d "build" ]; then
	echo "Removing old build folder"
	rm -rf ./build
fi

	echo "Making build folder"
	mkdir ./build
	mkdir ./build/rootfs

echo "Building initramfs"
gcc -static ./src/init.c -o ./build/rootfs/init
echo "initramfs completed successfully"

echo "Building child_process"
gcc -static ./src/child_process.c -o ./build/rootfs/child_process
echo "child_process completed successfully"

cd ./build/rootfs
find . | cpio -o -H newc | gzip > ../initramfs.cpio.gz
echo "Done!"
