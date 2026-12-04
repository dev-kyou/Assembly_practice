org	0x7c00
bits	16

entry:
	xor	ax,ax
	mov	ds,ax
	mov	ss,ax
	mov	sp,0x7c00

	mov	si,msg
	call	print_str

.input:
	mov	ah,0x00
	int	0x16
	cmp	al,13
	je	.enter

	mov	ah,0x0e
	int	0x10
	jmp	.input

.enter:
	mov	si,crlf
	call	print_str
	jmp	.input


print_str:
	lodsb
	or	al,al
	jz	.done
	mov	ah,0x0e
	int	0x10
	jmp	print_str

.done:
	ret

msg:
	db	"Type something:",13,10,0

crlf:
	db	13,10,0

	times 510 - ($-$$) db 0x00
	db	0x55,0xAA
	times	1474560 - ($-$$) db 0x00
