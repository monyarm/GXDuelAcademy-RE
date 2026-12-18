.file "_F_080C23A0.S"
.thumb
F_080C23A0:
    push	{r4, r5, lr}
    add	r4, r1, #0
    add	r5, r2, #0
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    cmp	r2, #49
    bhi	.L_return
    cmp	r2, #0
    blt	.L_skip
    cmp	r2, #1
    ble	.L_return
    cmp	r2, #2
    bne	.L_skip
    strh	r2, [r3, #0]
.L_skip:
    ldr	r1, =pda_mails
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #2
    add	r3, r0, r1
    ldrh	r0, [r3, #0]
    cmp	r0, #36
    beq	.L_return
    strh	r0, [r4, #0]
    ldrh	r0, [r3, #4]
    ldr	r1, [sp, #12]
    strh	r0, [r1, #0]
    ldrh	r0, [r3, #2]
    strh	r0, [r5, #0]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
