

if [! -f "build"]; then
	echo "Removing old build folder"
	rm -rf ./build
else
	echo "Making build folder"
	mkdir ./build
	mkdir ./build/rootfs
fi
echo "Building"
gcc -static ./src/init.c -o ./build/rootfs/init
echo "initramfs completed successfully"

cd ./build/rootfs
find . | cpio -o -H newc | gzip > ../initramfs.cpio.gz
echo "Done!"
