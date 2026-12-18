.file "_F_08077F68.S"
.thumb
F_08077F68:
    push	{r4, lr}
    ldr	r4, =DuelState
    ldr	r1, [r4, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #59
    movs	r2, #8
    bl	DrawDialogueNumber
    ldr	r1, [r4, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    bl	F_0806C578
    ldr	r1, =PlayerDuelData
    ldr	r0, =0x00005669
    add	r1, r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
