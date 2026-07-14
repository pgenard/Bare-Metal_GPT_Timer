	.arch armv8-a+crc
	.file	"string.c"
	.text
	.align	2
	.global	strlen
	.type	strlen, %function
strlen:
	sub	sp, sp, #32
	str	x0, [sp, 8]
	str	wzr, [sp, 28]
	b	.L2
.L3:
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L2:
	ldr	x0, [sp, 8]
	add	x1, x0, 1
	str	x1, [sp, 8]
	ldrb	w0, [x0]
	cmp	w0, 0
	bne	.L3
	ldr	w0, [sp, 28]
	add	sp, sp, 32
	ret
	.size	strlen, .-strlen
	.align	2
	.global	strcmp
	.type	strcmp, %function
strcmp:
	sub	sp, sp, #16
	str	x0, [sp, 8]
	str	x1, [sp]
	b	.L6
.L8:
	ldr	x0, [sp, 8]
	add	x0, x0, 1
	str	x0, [sp, 8]
	ldr	x0, [sp]
	add	x0, x0, 1
	str	x0, [sp]
.L6:
	ldr	x0, [sp, 8]
	ldrb	w0, [x0]
	cmp	w0, 0
	beq	.L7
	ldr	x0, [sp, 8]
	ldrb	w1, [x0]
	ldr	x0, [sp]
	ldrb	w0, [x0]
	cmp	w1, w0
	beq	.L8
.L7:
	ldr	x0, [sp, 8]
	ldrb	w0, [x0]
	mov	w1, w0
	ldr	x0, [sp]
	ldrb	w0, [x0]
	sub	w0, w1, w0
	add	sp, sp, 16
	ret
	.size	strcmp, .-strcmp
	.align	2
	.global	strncmp
	.type	strncmp, %function
strncmp:
	sub	sp, sp, #48
	str	x0, [sp, 24]
	str	x1, [sp, 16]
	str	w2, [sp, 12]
	b	.L11
.L14:
	ldr	x0, [sp, 24]
	add	x1, x0, 1
	str	x1, [sp, 24]
	ldrb	w0, [x0]
	strb	w0, [sp, 47]
	ldr	x0, [sp, 16]
	add	x1, x0, 1
	str	x1, [sp, 16]
	ldrb	w0, [x0]
	strb	w0, [sp, 46]
	ldrb	w1, [sp, 47]
	ldrb	w0, [sp, 46]
	cmp	w1, w0
	beq	.L12
	ldrb	w1, [sp, 47]
	ldrb	w0, [sp, 46]
	sub	w0, w1, w0
	b	.L13
.L12:
	ldrb	w0, [sp, 47]
	cmp	w0, 0
	bne	.L11
	mov	w0, 0
	b	.L13
.L11:
	ldr	w0, [sp, 12]
	sub	w1, w0, #1
	str	w1, [sp, 12]
	cmp	w0, 0
	bne	.L14
	mov	w0, 0
.L13:
	add	sp, sp, 48
	ret
	.size	strncmp, .-strncmp
	.align	2
	.global	strtoul_hex
	.type	strtoul_hex, %function
strtoul_hex:
	sub	sp, sp, #32
	str	x0, [sp, 8]
	str	xzr, [sp, 24]
	ldr	x0, [sp, 8]
	ldrb	w0, [x0]
	cmp	w0, 48
	bne	.L18
	ldr	x0, [sp, 8]
	add	x0, x0, 1
	ldrb	w0, [x0]
	cmp	w0, 120
	beq	.L17
	ldr	x0, [sp, 8]
	add	x0, x0, 1
	ldrb	w0, [x0]
	cmp	w0, 88
	bne	.L18
.L17:
	ldr	x0, [sp, 8]
	add	x0, x0, 2
	str	x0, [sp, 8]
	b	.L18
.L23:
	ldr	x0, [sp, 8]
	ldrb	w0, [x0]
	cmp	w0, 47
	bls	.L19
	ldr	x0, [sp, 8]
	ldrb	w0, [x0]
	cmp	w0, 57
	bhi	.L19
	ldr	x0, [sp, 8]
	ldrb	w0, [x0]
	sub	w0, w0, #48
	str	w0, [sp, 20]
	b	.L20
.L19:
	ldr	x0, [sp, 8]
	ldrb	w0, [x0]
	cmp	w0, 96
	bls	.L21
	ldr	x0, [sp, 8]
	ldrb	w0, [x0]
	cmp	w0, 102
	bhi	.L21
	ldr	x0, [sp, 8]
	ldrb	w0, [x0]
	sub	w0, w0, #87
	str	w0, [sp, 20]
	b	.L20
.L21:
	ldr	x0, [sp, 8]
	ldrb	w0, [x0]
	cmp	w0, 64
	bls	.L22
	ldr	x0, [sp, 8]
	ldrb	w0, [x0]
	cmp	w0, 70
	bhi	.L22
	ldr	x0, [sp, 8]
	ldrb	w0, [x0]
	sub	w0, w0, #55
	str	w0, [sp, 20]
.L20:
	ldr	x0, [sp, 24]
	lsl	x0, x0, 4
	str	x0, [sp, 24]
	ldr	w0, [sp, 20]
	ldr	x1, [sp, 24]
	orr	x0, x1, x0
	str	x0, [sp, 24]
	ldr	x0, [sp, 8]
	add	x0, x0, 1
	str	x0, [sp, 8]
.L18:
	ldr	x0, [sp, 8]
	ldrb	w0, [x0]
	cmp	w0, 0
	bne	.L23
.L22:
	ldr	x0, [sp, 24]
	add	sp, sp, 32
	ret
	.size	strtoul_hex, .-strtoul_hex
	.ident	"GCC: (Arm GNU Toolchain 14.3.Rel1 (Build arm-14.174)) 14.3.1 20250623"
