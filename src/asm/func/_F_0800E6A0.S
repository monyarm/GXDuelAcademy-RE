.file "_F_0800E6A0.S"
.thumb
F_0800E6A0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r3, r0, #0
    add	r4, r1, #0
    add	r5, r2, #0
    movs	r1, #1
    and	r0, r1
    lsl	r6, r0, #7
    movs	r1, #127
    add	r0, r4, #0
    and	r0, r1
    orr	r6, r0
    cmp	r4, #15
    bls	.L_skip
    b	.L_case_2
.L_skip:
    lsl	r0, r4, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
.L_case:
    ldr	r2, =PlayerDuelData
    add	r0, r4, r5
    movs	r1, #11
    mul	r1, r3
    add	r0, r0, r1
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r2, r2, r1
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    b	.L_return
    .ltorg
.L_case_7:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r0, r5, r0
    ldr	r2, =0x00002824
    b	.L_skip_2
    .ltorg
.L_case_4:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r0, r5, r0
    ldr	r7, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r1, r7
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r0, r5, r0
    ldr	r2, =0x00002924
    b	.L_skip_2
    .ltorg
.L_case_3:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r0, r5, r0
    ldr	r7, =PlayerDuelData_unk_29A4_0
    add	r1, r1, r7
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r0, r5, r0
    ldr	r2, =0x00002A24
.L_skip_2:
    add	r1, r1, r2
.L_skip_3:
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    movs	r0, #1
    and	r4, r0
    lsl	r0, r4, #7
    movs	r1, #127
    and	r3, r1
    orr	r0, r3
    b	.L_return
.L_case_2:
    movs	r4, #0
    ldr	r0, =PlayerDuelData
    movs	r7, #48
    add	r7, r7, r0
    mov	r8, r7
    mov	ip, r4
    mov	r9, r0
.L_loop_3:
    mov	r1, r9
    ldrb	r1, [r1, #27]
    lsl	r0, r1, #25
    movs	r3, #0
    cmp	r0, #0
    beq	.L_skip_4
    mov	r2, ip
    add	r2, r8
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r0, r0, r1
    ldrb	r0, [r0, #27]
    lsl	r1, r0, #25
.L_loop_2:
    ldr	r0, [r2, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    cmp	r0, r6
    bne	.L_skip_5
    ldrh	r7, [r2, #2]
    lsl	r0, r7, #20
    lsr	r0, r0, #24
    cmp	r0, r5
    beq	.L_loop
.L_skip_5:
    add	r2, #80
    add	r3, #1
    lsr	r0, r1, #25
    cmp	r3, r0
    blt	.L_loop_2
.L_skip_4:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	ip, r0
    add	r9, r0
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop_3
    movs	r0, #1
    neg	r0, r0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
