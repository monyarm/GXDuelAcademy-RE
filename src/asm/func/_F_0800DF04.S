.file "_F_0800DF04.S"
.thumb
F_0800DF04:
    add	r3, r0, #0
    add	r0, r1, #0
    sub	r0, #11
    cmp	r0, #4
    bhi	.L_skip
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case_5:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r0, r2, r0
    ldr	r2, =0x00002824
    b	.L_skip_2
    .ltorg
.L_case_2:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r0, r2, r0
    ldr	r2, =0x000028A4
    b	.L_skip_2
    .ltorg
.L_case_3:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r0, r2, r0
    ldr	r2, =0x00002924
    b	.L_skip_2
    .ltorg
.L_case:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r0, r2, r0
    ldr	r2, =0x000029A4
    b	.L_skip_2
    .ltorg
.L_case_4:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r0, r2, r0
    ldr	r2, =0x00002A24
.L_skip_2:
    add	r1, r1, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #255
.L_return:
    bx	lr
