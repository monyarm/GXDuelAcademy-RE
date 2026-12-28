.file "listRitualCandidates.S"
.thumb
ListRitualCandidates:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #132
    mov	r9, r0
    add	r6, r1, #0
    str	r2, [sp, #128]
    movs	r0, #0
    mov	r8, r0
    movs	r7, #0
    movs	r5, #0
.L_loop:
    movs	r1, #0
    mov	sl, r1
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r2, =Duelist
    add	r1, r1, r2
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
    lsr	r0, r2, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_CONTRACT_WITH_THE_ABYSS
    cmp	r1, r0
    beq	.L_skip
    add	r0, #126
    cmp	r1, r0
    beq	.L_skip_2
    ldr	r0, =ritual_table
    add	r0, r5, r0
    ldr	r1, [r0, #0]
    lsl	r1, r1, #6
    lsr	r1, r1, #19
    lsr	r0, r2, #16
    ldr	r2, =card_number_to_id
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r0, =ritual_table
    add	r0, r5, r0
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #19
    lsr	r0, r0, #19
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    cmp	r0, #2
    bne	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_2:
    ldr	r0, =ritual_table
    add	r4, r5, r0
    ldrh	r2, [r4, #0]
    lsl	r0, r2, #19
    lsr	r0, r0, #19
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    cmp	r0, #5
    bne	.L_skip_6
    movs	r2, #1
    mov	sl, r2
.L_skip_6:
    ldrh	r4, [r4, #0]
    lsl	r1, r4, #19
    ldr	r0, =0xC6380000
.L_skip_3:
    cmp	r1, r0
    beq	.L_skip_5
.L_skip_4:
    mov	r0, sl
    cmp	r0, #0
    beq	.L_skip_7
.L_skip_5:
    mov	r0, r9
    add	r1, r7, #0
    bl	FindRitualMonsterInHand
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    add	r4, r1, #0
    cmp	r1, #255
    beq	.L_skip_7
    lsl	r2, r6, #24
    mov	r0, r9
    lsr	r2, r2, #24
    mov	r3, sp
    bl	FindRitualTributes
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_8
    cmp	r0, #3
    bne	.L_skip_7
.L_skip_8:
    ldr	r0, [sp, #128]
    add	r0, r8
    strb	r4, [r0, #0]
    movs	r1, #1
    add	r8, r1
.L_skip_7:
    add	r5, #4
    add	r7, #1
    cmp	r7, #22
    bls	.L_loop
    mov	r0, r8
    add	sp, #132
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
