.file "canTarget4StarredLadybugOfDoom.S"
.thumb
CanTarget4StarredLadybugOfDoom:
    push	{r4, r5, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r5, =PlayerDuelData
    movs	r2, #127
    and	r2, r1
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    movs	r4, #128
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r3, r3, r1
    add	r3, r3, r5
    ldr	r2, [r3, #48]
    lsl	r2, r2, #12
    lsr	r2, r2, #24
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    movs	r1, #1
    eor	r0, r1
    lsl	r0, r0, #7
    and	r0, r4
    cmp	r2, r0
    bne	.L_skip
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    add	r0, r3, #0
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #4
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
