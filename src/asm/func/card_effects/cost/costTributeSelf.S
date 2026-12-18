.file "costTributeSelf.S"
.thumb
CostTributeSelf:
@ name: low confidence, shared by #5193; #5196; #5202; #5304; #5305; A-Team: Trap Disposal Unit
    push	{r4, r5, lr}
    ldrb	r1, [r0, #0]
    lsl	r4, r1, #31
    lsr	r4, r4, #31
    ldrh	r0, [r0, #0]
    lsl	r3, r0, #23
    lsr	r1, r3, #24
    ldr	r5, =PlayerDuelData
    add	r2, r1, #0
    movs	r0, #127
    and	r0, r2
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r3, r1, #0
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r2, r2, r0
    add	r2, r2, r5
    ldrh	r2, [r2, #36]
    lsl	r2, r2, #17
    lsr	r2, r2, #17
    add	r0, r4, #0
    bl	F_080184EC
    movs	r0, #1
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
