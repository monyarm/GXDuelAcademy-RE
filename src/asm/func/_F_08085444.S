.file "_F_08085444.S"
.thumb
F_08085444:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r8, r1
    ldr	r0, [r2, #0]
    lsl	r1, r0, #21
    lsr	r3, r1, #21
    lsl	r0, r0, #13
    lsr	r7, r0, #24
    cmp	r5, #3
    bls	.L_case
    ldr	r1, =CardListParams
    ldrh	r2, [r1, #8]
    lsl	r0, r2, #20
    lsr	r0, r0, #20
    add	r2, r1, #0
    cmp	r0, #9
    bhi	.L_case_2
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
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_2
    .word .L_case_4
    .word .L_case
    .word .L_case
.L_case_4:
    add	r0, r5, #0
    add	r0, #16
    b	.L_skip
.L_case_2:
    ldr	r0, [r2, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #22
    cmp	r0, #1
    bls	.L_case
.L_case_3:
    add	r0, r5, #0
    add	r0, #8
.L_skip:
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_case:
    movs	r2, #127
    and	r2, r7
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bhi	.L_skip_2
    ldr	r3, =PlayerDuelData
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r6, r1, r3
    ldrh	r1, [r6, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DD954
    add	r4, r0, #0
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_3
    ldr	r1, =BaseMemoryAddr
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldrh	r6, [r6, #36]
    lsl	r0, r6, #17
    lsr	r0, r0, #17
    bl	F_080DD97C
    add	r4, r0, #0
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_4
    ldr	r1, =BaseMemoryAddr
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =card_name_offsets_jp
    lsl	r0, r3, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r1, =card_name_offsets - 0x4
    lsl	r0, r3, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_5:
    add	r4, r1, r0
.L_skip_3:
    add	r0, r7, #0
    bl	F_08085404
    add	r2, r0, #0
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    movs	r1, #128
    lsl	r1, r1, #6
    add	r0, r1, #0
    orr	r2, r0
    add	r0, r5, #0
    mov	r1, r8
    add	r3, r4, #0
    bl	F_080E03B8
    add	r0, r5, #0
    mov	r1, r8
    movs	r2, #10
    add	r3, r4, #0
    bl	F_080E03B8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
