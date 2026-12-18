.file "_F_0800DFB4.S"
.thumb
F_0800DFB4:
    push	{r4, r5, lr}
    add	r5, r0, #0
    add	r0, r1, #0
    sub	r0, #11
    cmp	r0, #4
    bhi	.L_skip
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case_5:
    ldr	r4, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r0, r5, #0
    mul	r0, r3
    add	r0, r2, r0
    ldr	r2, =0x00002824
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r4, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r0, r5, #0
    mul	r0, r3
    add	r0, r2, r0
    ldr	r2, =0x000028A4
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r4, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r0, r5, #0
    mul	r0, r3
    add	r0, r2, r0
    ldr	r2, =0x00002924
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    ldr	r4, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r0, r5, #0
    mul	r0, r3
    add	r0, r2, r0
    ldr	r2, =0x000029A4
.L_skip_2:
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r4, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r0, r5, #0
    mul	r0, r3
    add	r0, r2, r0
    ldr	r2, =0x00002A24
.L_skip_3:
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
