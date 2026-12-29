

echo "Static Build of init.c"
gcc -static ./init.c -o ./initramfs/init


if [ ! -d "initramfs_build" ]; then
	echo "initramfs_build folder does not exist.Creating folder now..."
	mkdir ./initramfs_build
fi

echo "~~~~~~~~~Ensure all initramfs files are located in ./initramfs!~~~~~~~~~"
cd ./initramfs
find . | cpio -o -H newc | gzip > ../initramfs_build/initramfs.cpio.gz
echo "Done!"
