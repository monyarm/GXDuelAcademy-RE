.file "getCardFieldSpritePtr.S"
.thumb
GetCardFieldSpritePtr:
    push	{r4, lr}
    ldr	r3, [r0, #0]
    lsl	r0, r3, #13
    lsr	r2, r0, #24
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    lsl	r1, r3, #21
    lsr	r1, r1, #21
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r1
    lsl	r0, r0, #8
    ldr	r1, =card_bitmaps
    add	r0, r0, r1
    b	.L_return
    .ltorg
.L_skip:
    ldr	r4, =token_pointer_table
    ldr	r3, =PlayerDuelData
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    add	r0, #128
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
