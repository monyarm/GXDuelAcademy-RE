.file "_F_080EEF60.S"
.thumb
F_080EEF60:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    ldr	r0, =SoundDriver
    movs	r1, #217
    lsl	r1, r1, #2
    add	r5, r0, r1
    ldrh	r4, [r5, #0]
    movs	r0, #16
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    cmp	r2, #0
    beq	.L_skip
    movs	r2, #1
.L_skip:
    ldr	r3, =REG_SOUNDCNT_H
    ldrh	r1, [r3, #0]
    cmp	r6, #0
    bne	.L_skip_2
    movs	r6, #204
    lsl	r6, r6, #6
    add	r0, r6, #0
    orr	r1, r0
    strh	r1, [r3, #0]
    ldr	r0, =0x0000FFEF
    and	r0, r4
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r0, =0xFFFFCCFF
    and	r1, r0
    movs	r6, #132
    lsl	r6, r6, #6
    add	r0, r6, #0
    orr	r1, r0
    strh	r1, [r3, #0]
    movs	r0, #16
    orr	r0, r4
.L_skip_3:
    strh	r0, [r5, #0]
    add	r0, r2, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
