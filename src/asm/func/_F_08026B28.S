.file "_F_08026B28.S"
.thumb
    push	{r4, lr}
    add	r2, r0, #0
    add	r3, r1, #0
    ldr	r4, =PlayerDuelData
    ldr	r1, =0x00005640
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    ldr	r1, =0x0003F200
    and	r0, r1
    movs	r1, #164
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip
    ldr	r2, =0x00005646
    add	r1, r4, r2
    ldrh	r2, [r1, #0]
    add	r0, r2, r3
    strh	r0, [r1, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    add	r0, r2, #0
    movs	r1, #5
    movs	r2, #0
    bl	F_08026970
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
