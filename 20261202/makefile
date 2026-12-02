run: boot.img
	bochs -q -f bochsrc.txt

boot.img: boot.s
	nasm boot.s -o boot.img

clean:
	del boot.img
