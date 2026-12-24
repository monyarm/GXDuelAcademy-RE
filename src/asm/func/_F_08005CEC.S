.file "_F_08005CEC.S"
.thumb
F_08005CEC:
    push	{lr}
    bl	ClearDuel
    bl	F_080061E8
    ldr	r0, =UnkRam_02020C88
    movs	r1, #8
    bl	FastClearMemory
    bl	LoadSavedDeck
    movs	r0, #0
    bl	FillDecks
    ldr	r0, =SysState
    movs	r1, #130
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #26
    bl	BuildFittedDeck
    movs	r0, #1
    bl	FillDecks
    movs	r0, #1
    movs	r1, #8
    bl	ShuffleZone
    movs	r0, #0
    bl	SetDuelTimers
    ldr	r2, =DuelState
    ldr	r0, =0x00000437
    add	r3, r2, r0
    movs	r0, #16
    neg	r0, r0
    movs	r1, #32
    strb	r1, [r3, #0]
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #6
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #1
    pop	{r1}
    bx	r1
    .ltorg
