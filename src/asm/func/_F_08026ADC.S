.file "_F_08026ADC.S"
.thumb
    push	{r4, r5, lr}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    ldr	r3, =PlayerDuelData
    ldr	r1, =0x00005640
    add	r0, r3, r1
    ldr	r0, [r0, #0]
    ldr	r1, =0x0003F200
    and	r0, r1
    movs	r1, #200
    lsl	r1, r1, #6
    cmp	r0, r1
    bne	.L_skip
    ldr	r0, =0x00005646
    add	r1, r3, r0
    ldrh	r3, [r1, #0]
    add	r0, r3, r2
    strh	r0, [r1, #0]
    b	.L_return
    .ltorg
.L_skip:
    lsl	r3, r2, #16
    lsr	r3, r3, #16
    add	r0, r5, #0
    movs	r1, #3
    add	r2, r4, #0
    bl	F_08026970
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
