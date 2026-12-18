.file "_F_08004F1C.S"
.thumb
F_08004F1C:
    push	{r4, lr}
    ldr	r0, =DuelState
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #6
    bne	.L_skip
    ldr	r1, =PlayerDuelData
    ldr	r0, =0x00005630
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    neg	r0, r0
    lsr	r4, r0, #31
    b	.L_skip_2
    .ltorg
.L_skip:
    bl	F_08026250
    lsl	r0, r0, #16
    lsr	r4, r0, #16
.L_skip_2:
    bl	F_0800624C
    add	r0, r4, #0
    pop	{r4}
    pop	{r1}
    bx	r1
