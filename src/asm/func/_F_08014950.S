.file "_F_08014950.S"
.thumb
    movs	r2, #1
    ldr	r0, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    bl	F_080152B0
.L_skip:
    movs	r3, #0
    movs	r5, #0
    ldr	r1, =PlayerDuelData
    ldr	r6, [sp, #56]
    sub	r2, r2, r6
    movs	r0, #11
    mul	r0, r2
    ldr	r2, =0x00005610
    add	r1, r1, r2
    add	r2, r0, r1
.L_loop:
    ldrb	r0, [r2, #0]
    cmp	r0, #255
    beq	.L_skip_2
    movs	r3, #1
.L_skip_2:
    add	r2, #1
    add	r5, #1
    cmp	r5, #4
    bgt	.L_skip_3
    cmp	r3, #0
    beq	.L_loop
.L_skip_3:
    cmp	r3, #0
    bne	.L_skip_4
    bl	F_080152B0
.L_skip_4:
    ldr	r0, [r7, #4]
    ldr	r3, =0xFFFFFC18
    add	r0, r0, r3
    bl	F_080152AE
    .ltorg
