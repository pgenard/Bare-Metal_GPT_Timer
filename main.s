	.arch armv8-a+crc
	.file	"main.c"
	.text
	.global	command
	.bss
	.align	3
	.type	command, %object
	.size	command, 64
command:
	.zero	64
	.global	irq_count
	.align	3
	.type	irq_count, %object
	.size	irq_count, 8
irq_count:
	.zero	8
	.local	gpt_start_count
	.comm	gpt_start_count,4,4
	.text
	.align	2
	.type	route_irq_to_el2, %function
route_irq_to_el2:
	sub	sp, sp, #16
	// Start of user assembly
// 57 "main.c" 1
	mrs x0, HCR_EL2
// 0 "" 2
	// End of user assembly
	str	x0, [sp, 8]
	ldr	x0, [sp, 8]
	orr	x0, x0, 16
	str	x0, [sp, 8]
	ldr	x0, [sp, 8]
	// Start of user assembly
// 63 "main.c" 1
	msr HCR_EL2, x0
isb
// 0 "" 2
	// End of user assembly
	nop
	add	sp, sp, 16
	ret
	.size	route_irq_to_el2, .-route_irq_to_el2
	.section	.rodata
	.align	3
.LC0:
	.string	"GICD_CTLR="
	.align	3
.LC1:
	.string	"\n"
	.text
	.align	2
	.type	gic_enable_group1, %function
gic_enable_group1:
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	mov	x0, 947912704
	ldr	w1, [x0]
	mov	x0, 947912704
	orr	w1, w1, 2
	str	w1, [x0]
	adrp	x0, .LC0
	add	x0, x0, :lo12:.LC0
	bl	uart_write
	mov	x0, 947912704
	ldr	w0, [x0]
	bl	uart_print_hex
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	nop
	ldp	x29, x30, [sp], 16
	ret
	.size	gic_enable_group1, .-gic_enable_group1
	.align	2
	.type	gic_wait_rwp, %function
gic_wait_rwp:
	nop
.L4:
	mov	x0, 160
	movk	x0, 0x3880, lsl 16
	ldr	w0, [x0]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L4
	nop
	nop
	ret
	.size	gic_wait_rwp, .-gic_wait_rwp
	.align	2
	.global	gic_set_uart1_group1
	.type	gic_set_uart1_group1, %function
gic_set_uart1_group1:
	mov	x0, 132
	movk	x0, 0x3880, lsl 16
	mov	w1, 67108864
	str	w1, [x0]
	nop
	ret
	.size	gic_set_uart1_group1, .-gic_set_uart1_group1
	.align	2
	.global	gic_disable_distributor
	.type	gic_disable_distributor, %function
gic_disable_distributor:
	stp	x29, x30, [sp, -32]!
	mov	x29, sp
	mov	x0, 947912704
	ldr	w0, [x0]
	str	w0, [sp, 28]
	mov	x0, 947912704
	str	wzr, [x0]
	// Start of user assembly
// 101 "main.c" 1
	dsb sy
// 0 "" 2
// 102 "main.c" 1
	isb
// 0 "" 2
	// End of user assembly
	bl	gic_wait_rwp
	nop
	ldp	x29, x30, [sp], 32
	ret
	.size	gic_disable_distributor, .-gic_disable_distributor
	.align	2
	.global	gic_test_enable_write
	.type	gic_test_enable_write, %function
gic_test_enable_write:
	sub	sp, sp, #16
	mov	x0, 256
	movk	x0, 0x3880, lsl 16
	str	x0, [sp, 8]
	ldr	x0, [sp, 8]
	mov	w1, 67108864
	str	w1, [x0]
	nop
	add	sp, sp, 16
	ret
	.size	gic_test_enable_write, .-gic_test_enable_write
	.align	2
	.global	gic_redistributor_wake
	.type	gic_redistributor_wake, %function
gic_redistributor_wake:
	sub	sp, sp, #16
	mov	x0, 20
	movk	x0, 0x3888, lsl 16
	ldr	w0, [x0]
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	and	w0, w0, -3
	str	w0, [sp, 12]
	mov	x0, 20
	movk	x0, 0x3888, lsl 16
	ldr	w1, [sp, 12]
	str	w1, [x0]
	nop
.L9:
	mov	x0, 20
	movk	x0, 0x3888, lsl 16
	ldr	w0, [x0]
	and	w0, w0, 4
	cmp	w0, 0
	bne	.L9
	nop
	nop
	add	sp, sp, 16
	ret
	.size	gic_redistributor_wake, .-gic_redistributor_wake
	.align	2
	.global	gic_distributor_enable
	.type	gic_distributor_enable, %function
gic_distributor_enable:
	sub	sp, sp, #16
	mov	x0, 947912704
	ldr	w0, [x0]
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	orr	w0, w0, 32
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	orr	w0, w0, 2
	str	w0, [sp, 12]
	mov	x0, 947912704
	ldr	w1, [sp, 12]
	str	w1, [x0]
	// Start of user assembly
// 144 "main.c" 1
	dsb sy
// 0 "" 2
// 145 "main.c" 1
	isb
// 0 "" 2
	// End of user assembly
	nop
	add	sp, sp, 16
	ret
	.size	gic_distributor_enable, .-gic_distributor_enable
	.align	2
	.global	gic_enable_uart1
	.type	gic_enable_uart1, %function
gic_enable_uart1:
	mov	x0, 260
	movk	x0, 0x3880, lsl 16
	mov	w1, 67108864
	str	w1, [x0]
	nop
	ret
	.size	gic_enable_uart1, .-gic_enable_uart1
	.align	2
	.global	gic_route_uart1
	.type	gic_route_uart1, %function
gic_route_uart1:
	mov	x0, 25040
	movk	x0, 0x3880, lsl 16
	str	xzr, [x0]
	nop
	ret
	.size	gic_route_uart1, .-gic_route_uart1
	.align	2
	.global	gic_set_priority
	.type	gic_set_priority, %function
gic_set_priority:
	sub	sp, sp, #16
	str	w0, [sp, 12]
	ldr	w1, [sp, 12]
	mov	x0, 1024
	movk	x0, 0x3880, lsl 16
	add	x0, x1, x0
	mov	x1, x0
	mov	w0, -128
	strb	w0, [x1]
	nop
	add	sp, sp, 16
	ret
	.size	gic_set_priority, .-gic_set_priority
	.align	2
	.type	gic_cpu_enable, %function
gic_cpu_enable:
	sub	sp, sp, #16
	// Start of user assembly
// 168 "main.c" 1
	mrs x0, ICC_SRE_EL2
// 0 "" 2
	// End of user assembly
	str	x0, [sp, 8]
	// Start of user assembly
// 171 "main.c" 1
	mrs x0, ICC_SRE_EL2
orr x0, x0, #1
msr ICC_SRE_EL2, x0
isb
// 0 "" 2
	// End of user assembly
	str	x0, [sp, 8]
	mov	x0, 255
	str	x0, [sp, 8]
	ldr	x0, [sp, 8]
	// Start of user assembly
// 180 "main.c" 1
	msr ICC_PMR_EL1, x0
isb
// 0 "" 2
	// End of user assembly
	mov	x0, 1
	str	x0, [sp, 8]
	ldr	x0, [sp, 8]
	// Start of user assembly
// 188 "main.c" 1
	msr ICC_IGRPEN1_EL1, x0
isb
// 0 "" 2
	// End of user assembly
	nop
	add	sp, sp, 16
	ret
	.size	gic_cpu_enable, .-gic_cpu_enable
	.section	.rodata
	.align	3
.LC2:
	.string	": "
	.text
	.align	2
	.type	command_md, %function
command_md:
	stp	x29, x30, [sp, -48]!
	mov	x29, sp
	str	x0, [sp, 24]
	ldr	x0, [sp, 24]
	str	x0, [sp, 40]
	ldr	x0, [sp, 24]
	bl	uart_print_hex
	adrp	x0, .LC2
	add	x0, x0, :lo12:.LC2
	bl	uart_write
	ldr	x0, [sp, 40]
	ldr	w0, [x0]
	bl	uart_print_hex
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	nop
	ldp	x29, x30, [sp], 48
	ret
	.size	command_md, .-command_md
	.section	.rodata
	.align	3
.LC3:
	.string	"Commands:\n"
	.align	3
.LC4:
	.string	"  gpt\n"
	.align	3
.LC5:
	.string	"  hello\n"
	.align	3
.LC6:
	.string	"  help\n"
	.align	3
.LC7:
	.string	"  md <address>\n"
	.align	3
.LC8:
	.string	"  uname\n"
	.text
	.align	2
	.type	command_help, %function
command_help:
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	adrp	x0, .LC3
	add	x0, x0, :lo12:.LC3
	bl	uart_write
	adrp	x0, .LC4
	add	x0, x0, :lo12:.LC4
	bl	uart_write
	adrp	x0, .LC5
	add	x0, x0, :lo12:.LC5
	bl	uart_write
	adrp	x0, .LC6
	add	x0, x0, :lo12:.LC6
	bl	uart_write
	adrp	x0, .LC7
	add	x0, x0, :lo12:.LC7
	bl	uart_write
	adrp	x0, .LC8
	add	x0, x0, :lo12:.LC8
	bl	uart_write
	nop
	ldp	x29, x30, [sp], 16
	ret
	.size	command_help, .-command_help
	.section	.rodata
	.align	3
.LC9:
	.string	"[Bare-Metal i.MX8MP by Pierre GENARD (PGEN) #4]\n"
	.align	3
.LC10:
	.string	"  UART Driver with RX Interrupts\n"
	.align	3
.LC11:
	.string	"  UART Driver with TX Polling\n"
	.align	3
.LC12:
	.string	"  UART Circular Buffer\n"
	.align	3
.LC13:
	.string	"  GICv3 Init\n"
	.align	3
.LC14:
	.string	"  Basic Shell with Debug Commands\n"
	.align	3
.LC15:
	.string	"  Timer Driver\n"
	.text
	.align	2
	.type	command_uname, %function
command_uname:
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	adrp	x0, .LC9
	add	x0, x0, :lo12:.LC9
	bl	uart_write
	adrp	x0, .LC10
	add	x0, x0, :lo12:.LC10
	bl	uart_write
	adrp	x0, .LC11
	add	x0, x0, :lo12:.LC11
	bl	uart_write
	adrp	x0, .LC12
	add	x0, x0, :lo12:.LC12
	bl	uart_write
	adrp	x0, .LC13
	add	x0, x0, :lo12:.LC13
	bl	uart_write
	adrp	x0, .LC14
	add	x0, x0, :lo12:.LC14
	bl	uart_write
	adrp	x0, .LC15
	add	x0, x0, :lo12:.LC15
	bl	uart_write
	nop
	ldp	x29, x30, [sp], 16
	ret
	.size	command_uname, .-command_uname
	.section	.rodata
	.align	3
.LC16:
	.string	"Hello !\n"
	.text
	.align	2
	.type	command_hello, %function
command_hello:
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	adrp	x0, .LC16
	add	x0, x0, :lo12:.LC16
	bl	uart_write
	nop
	ldp	x29, x30, [sp], 16
	ret
	.size	command_hello, .-command_hello
	.section	.rodata
	.align	3
.LC17:
	.string	"Unknown command\n"
	.text
	.align	2
	.type	command_unknown, %function
command_unknown:
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	adrp	x0, .LC17
	add	x0, x0, :lo12:.LC17
	bl	uart_write
	nop
	ldp	x29, x30, [sp], 16
	ret
	.size	command_unknown, .-command_unknown
	.section	.rodata
	.align	3
.LC18:
	.string	"Seconds="
	.align	3
.LC19:
	.string	" (CNT="
	.align	3
.LC20:
	.string	")"
	.text
	.align	2
	.type	command_gpt, %function
command_gpt:
	stp	x29, x30, [sp, -32]!
	mov	x29, sp
	bl	gpt_read_cnt
	str	w0, [sp, 28]
	adrp	x0, gpt_start_cnt
	add	x0, x0, :lo12:gpt_start_cnt
	ldr	w0, [x0]
	ldr	w1, [sp, 28]
	sub	w0, w1, w0
	str	w0, [sp, 24]
	ldr	w1, [sp, 24]
	mov	w0, 56963
	movk	w0, 0x431b, lsl 16
	umull	x0, w1, w0
	lsr	x0, x0, 32
	lsr	w1, w0, 22
	adrp	x0, gpt_seconds
	add	x0, x0, :lo12:gpt_seconds
	str	w1, [x0]
	adrp	x0, .LC18
	add	x0, x0, :lo12:.LC18
	bl	uart_write
	adrp	x0, gpt_seconds
	add	x0, x0, :lo12:gpt_seconds
	ldr	w0, [x0]
	bl	uart_print_dec
	adrp	x0, .LC19
	add	x0, x0, :lo12:.LC19
	bl	uart_write
	ldr	w0, [sp, 28]
	bl	uart_print_hex
	adrp	x0, .LC20
	add	x0, x0, :lo12:.LC20
	bl	uart_write
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	nop
	ldp	x29, x30, [sp], 32
	ret
	.size	command_gpt, .-command_gpt
	.section	.rodata
	.align	3
.LC21:
	.string	"help"
	.align	3
.LC22:
	.string	"gpt"
	.align	3
.LC23:
	.string	"md "
	.align	3
.LC24:
	.string	"hello"
	.align	3
.LC25:
	.string	"uname"
	.text
	.align	2
	.type	parse_command, %function
parse_command:
	stp	x29, x30, [sp, -48]!
	mov	x29, sp
	str	x0, [sp, 24]
	adrp	x0, .LC21
	add	x1, x0, :lo12:.LC21
	ldr	x0, [sp, 24]
	bl	strcmp
	cmp	w0, 0
	bne	.L22
	bl	command_help
	b	.L28
.L22:
	adrp	x0, .LC22
	add	x1, x0, :lo12:.LC22
	ldr	x0, [sp, 24]
	bl	strcmp
	cmp	w0, 0
	bne	.L24
	bl	command_gpt
	b	.L28
.L24:
	mov	w2, 3
	adrp	x0, .LC23
	add	x1, x0, :lo12:.LC23
	ldr	x0, [sp, 24]
	bl	strncmp
	cmp	w0, 0
	bne	.L25
	ldr	x0, [sp, 24]
	add	x0, x0, 3
	bl	strtoul_hex
	str	x0, [sp, 40]
	ldr	x0, [sp, 40]
	bl	command_md
	b	.L28
.L25:
	adrp	x0, .LC24
	add	x1, x0, :lo12:.LC24
	ldr	x0, [sp, 24]
	bl	strcmp
	cmp	w0, 0
	bne	.L26
	bl	command_hello
	b	.L28
.L26:
	adrp	x0, .LC25
	add	x1, x0, :lo12:.LC25
	ldr	x0, [sp, 24]
	bl	strcmp
	cmp	w0, 0
	bne	.L27
	bl	command_uname
	b	.L28
.L27:
	bl	command_unknown
.L28:
	nop
	ldp	x29, x30, [sp], 48
	ret
	.size	parse_command, .-parse_command
	.section	.rodata
	.align	3
.LC26:
	.string	"Command> "
	.text
	.align	2
	.global	main
	.type	main, %function
main:
	stp	x29, x30, [sp, -32]!
	mov	x29, sp
	bl	uart_init
	bl	gpt_init
	bl	gpt_read_cnt
	mov	w1, w0
	adrp	x0, gpt_start_cnt
	add	x0, x0, :lo12:gpt_start_cnt
	str	w1, [x0]
	adrp	x0, gpt_seconds
	add	x0, x0, :lo12:gpt_seconds
	str	wzr, [x0]
	bl	gic_redistributor_wake
	bl	gic_distributor_enable
	bl	gic_set_uart1_group1
	mov	w0, 58
	bl	gic_set_priority
	bl	gic_route_uart1
	bl	gic_enable_uart1
	// Start of user assembly
// 295 "main.c" 1
	msr DAIFClr, #0xf
isb
// 0 "" 2
	// End of user assembly
	bl	route_irq_to_el2
	bl	gic_cpu_enable
	// Start of user assembly
// 303 "main.c" 1
	msr daifclr, #2
isb
// 0 "" 2
	// End of user assembly
.L30:
	adrp	x0, .LC26
	add	x0, x0, :lo12:.LC26
	bl	uart_write
	mov	w1, 64
	adrp	x0, command
	add	x0, x0, :lo12:command
	bl	uart_getline
	str	w0, [sp, 28]
	adrp	x0, command
	add	x0, x0, :lo12:command
	bl	parse_command
	b	.L30
	.size	main, .-main
	.ident	"GCC: (Arm GNU Toolchain 14.3.Rel1 (Build arm-14.174)) 14.3.1 20250623"
