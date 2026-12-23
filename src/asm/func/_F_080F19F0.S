.file "_F_080F19F0.S"
.thumb
F_080F19F0:
    push	{lr}
    add	r2, r0, #0
    ldr	r3, .L_F_080F1A1C
    movs	r1, #217
    lsl	r1, r1, #2
.L_F_080F19FA:
    add	r0, r3, r1
    ldrh	r1, [r0, #0]
.L_F_080F19FE:
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_F_080F1A24
    cmp	r2, #0
    blt	.L_skip
    ldr	r1, .L_pool
.L_F_080F1A0C:
    add	r0, r3, r1
.L_F_080F1A0E:
    movs	r3, #0
.L_F_080F1A10:
    ldrsh	r0, [r0, r3]
    cmp	r2, r0
.L_F_080F1A14:
    bne	.L_F_080F1A40
.L_skip:
    movs	r0, #1
    b	.L_return
.L_F_080F1A1A:
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_F_080F1A1C:
    .word SoundDriver
.L_pool:
    .word 0x0000036A
.L_F_080F1A24:
    ldr	r0, .L_F_080F1A3C
    add	r1, r3, r0
.L_F_080F1A28:
    movs	r3, #0
    ldrsh	r0, [r1, r3]
.L_F_080F1A2C:
    cmp	r0, #0
    blt	.L_F_080F1A40
.L_F_080F1A30:
    cmp	r2, #0
    blt	.L_F_080F1A38
    cmp	r0, r2
    bne	.L_F_080F1A40
.L_F_080F1A38:
    movs	r0, #2
    b	.L_return
.L_F_080F1A3C:
    .word 0x00000366
.L_F_080F1A40:
    movs	r0, #0
.L_return:
    pop	{r1}
.L_F_080F1A44:
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
