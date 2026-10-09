.file "_F_08014DFC.S"
.thumb
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    b	F_080152B0
.L_skip:
    ldr	r0, =0x00002B08
    ldr	r2, [sp, #56]
    add	r1, r2, #0
    mul	r1, r0
    ldr	r3, =PlayerDuelData
    add	r1, r1, r3
    ldrb	r4, [r1, #27]
    lsr	r2, r4, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip_2
    b	F_080152B0
.L_skip_2:
    movs	r2, #1
    movs	r5, #5
    movs	r0, #11
    ldr	r6, [sp, #56]
    mul	r0, r6
    add	r0, r3, r0
    ldr	r3, =0x00005615
    add	r1, r0, r3
.L_loop:
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    beq	.L_skip_3
    movs	r2, #0
.L_skip_3:
    add	r1, #1
    add	r5, #1
    cmp	r5, #9
    bgt	.L_skip_4
    cmp	r2, #0
    bne	.L_loop
.L_skip_4:
    cmp	r2, #0
    bne	.L_skip_5
    b	F_080152B0
.L_skip_5:
    ldr	r0, [r7, #4]
    ldr	r4, =0x000005DC
    add	r0, r0, r4
    b	F_080152AE
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
