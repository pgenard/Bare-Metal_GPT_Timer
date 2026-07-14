	.arch armv8-a+crc
	.file	"gpt.c"
	.text
	.global	gpt_seconds
	.bss
	.align	2
	.type	gpt_seconds, %object
	.size	gpt_seconds, 4
gpt_seconds:
	.zero	4
	.global	gpt_start_cnt
	.align	2
	.type	gpt_start_cnt, %object
	.size	gpt_start_cnt, 4
gpt_start_cnt:
	.zero	4
	.text
	.align	2
	.global	gpt_init
	.type	gpt_init, %function
gpt_init:
	mov	x0, 808255488
	str	wzr, [x0]
	mov	x0, 4
	movk	x0, 0x302d, lsl 16
	str	wzr, [x0]
	mov	x0, 808255488
	mov	w1, 321
	str	w1, [x0]
	nop
	ret
	.size	gpt_init, .-gpt_init
	.align	2
	.global	gpt_set_compare
	.type	gpt_set_compare, %function
gpt_set_compare:
	mov	x0, 16
	movk	x0, 0x302d, lsl 16
	mov	w1, 9216
	movk	w1, 0xf4, lsl 16
	str	w1, [x0]
	nop
	ret
	.size	gpt_set_compare, .-gpt_set_compare
	.section	.rodata
	.align	3
.LC0:
	.string	"GPT_IR="
	.align	3
.LC1:
	.string	"\n"
	.text
	.align	2
	.global	gpt_enable_irq
	.type	gpt_enable_irq, %function
gpt_enable_irq:
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	mov	x0, 12
	movk	x0, 0x302d, lsl 16
	ldr	w1, [x0]
	mov	x0, 12
	movk	x0, 0x302d, lsl 16
	orr	w1, w1, 1
	str	w1, [x0]
	adrp	x0, .LC0
	add	x0, x0, :lo12:.LC0
	bl	uart_write
	mov	x0, 12
	movk	x0, 0x302d, lsl 16
	ldr	w0, [x0]
	bl	uart_print_hex
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	nop
	ldp	x29, x30, [sp], 16
	ret
	.size	gpt_enable_irq, .-gpt_enable_irq
	.align	2
	.global	gpt_read_cnt
	.type	gpt_read_cnt, %function
gpt_read_cnt:
	mov	x0, 36
	movk	x0, 0x302d, lsl 16
	ldr	w0, [x0]
	ret
	.size	gpt_read_cnt, .-gpt_read_cnt
	.ident	"GCC: (Arm GNU Toolchain 14.3.Rel1 (Build arm-14.174)) 14.3.1 20250623"
