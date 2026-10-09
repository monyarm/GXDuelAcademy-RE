.file "_F_08014C4C.S"
.thumb
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip
    b	F_080152B0
.L_skip:
    ldr	r0, =PlayerDuelData
    add	r4, r1, #0
    movs	r1, #11
    ldr	r6, [sp, #56]
    mul	r1, r6
    ldr	r2, =0x00005610
    add	r0, r0, r2
    add	r3, r1, r0
    movs	r5, #4
.L_loop:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_2
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    ldr	r6, =PlayerDuelData
    add	r1, r1, r6
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000014AB
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #96
    cmp	r1, r0
    beq	.L_skip_3
    add	r0, #89
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_2
    .ltorg
.L_skip_4:
    ldr	r0, =0x000014AF
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    blt	.L_skip_2
    ldr	r0, =0x0000160F
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #2
    cmp	r1, r0
    blt	.L_skip_2
.L_skip_3:
    ldr	r0, [r7, #4]
    add	r0, #100
    str	r0, [r7, #4]
.L_skip_2:
    add	r3, #1
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    b	F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
