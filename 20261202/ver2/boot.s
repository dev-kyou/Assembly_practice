org	0x7c00
	bits	16
entry:
	mov	si, msg
.loop:
	lodsb
	or	al, al
	jz	.halt
	mov	ah, 0x0e
	int	0x10
	jmp	.loop
.halt:
	jmp	$

msg:
	db	"Hello, world!",13,10
	db	"Second,Line!!",0

	times	510 - ($-$$) db 0x00
	db	0x55, 0xAA
	times	1474560 - ($-$$) db 0x00
