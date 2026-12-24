.file "pickListCardForAi.S"
.thumb
PickListCardForAi:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    add	r2, r1, #0
    lsl	r0, r0, #16
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #1
    bl	CountEffectCandidates
    mov	r9, r0
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r5, #0
    mov	r7, r9
    sub	r7, #1
    cmp	r5, r9
    bge	.L_skip_3
    ldr	r6, =DuelState + 0x24
    ldr	r4, =CardListData
.L_loop:
    add	r0, r6, #0
    add	r1, r4, #0
    movs	r2, #4
    bl	LoadDataInWordChuncks
    add	r6, #4
    add	r4, #4
    add	r5, #1
    cmp	r5, r9
    blt	.L_loop
.L_skip_3:
    str	r7, [sp, #8]
.L_loop_3:
    movs	r0, #0
    str	r0, [sp, #4]
    movs	r5, #0
    ldr	r1, [sp, #8]
    cmp	r5, r1
    bge	.L_skip_4
    ldr	r2, =DUELIST_SIZE
    mov	sl, r2
    ldr	r7, =Duelist + Duelist_cards + 0x4
    mov	r8, r7
.L_loop_2:
    lsl	r0, r5, #2
    ldr	r1, =DuelState
    add	r0, r0, r1
    mov	ip, r0
    ldr	r2, [r0, #36]
    str	r2, [sp, #12]
    lsl	r0, r2, #13
    lsr	r4, r0, #24
    add	r0, r4, #0
    movs	r7, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    movs	r2, #128
    and	r0, r2
    asr	r0, r0, #7
    mov	r7, sl
    mul	r7, r0
    add	r0, r7, #0
    add	r1, r1, r0
    add	r1, r8
    ldr	r2, [r1, #0]
    add	r6, r5, #1
    lsl	r0, r6, #2
    ldr	r1, =DuelState
    add	r5, r0, r1
    ldr	r0, [r5, #36]
    lsl	r0, r0, #13
    lsr	r3, r0, #24
    add	r0, r3, #0
    movs	r7, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r3, #0
    movs	r7, #128
    and	r0, r7
    asr	r0, r0, #7
    mov	r7, sl
    mul	r7, r0
    add	r0, r7, #0
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #0]
    cmp	r2, r0
    bge	.L_skip_5
    movs	r0, #255
    and	r3, r0
    lsl	r1, r3, #11
    ldr	r0, =0xFFF807FF
    ldr	r2, [sp, #12]
    and	r0, r2
    orr	r0, r1
    mov	r7, ip
    str	r0, [r7, #36]
    movs	r0, #255
    and	r4, r0
    lsl	r1, r4, #11
    ldr	r0, [r5, #36]
    ldr	r2, =0xFFF807FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #36]
    movs	r7, #1
    str	r7, [sp, #4]
.L_skip_5:
    add	r5, r6, #0
    ldr	r0, [sp, #8]
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_4:
    ldr	r1, [sp, #4]
    cmp	r1, #0
    bne	.L_loop_3
    movs	r5, #0
    cmp	r5, r9
    bge	.L_skip_6
    ldr	r0, =DuelState
    ldr	r7, =AiPlannedSummon + 1
    add	r4, r0, #0
    add	r4, #36
    add	r6, r4, #0
.L_loop_4:
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldrb	r2, [r7, #0]
    cmp	r0, r2
    bne	.L_skip_7
    cmp	r5, #0
    beq	.L_skip_7
    mov	r0, sp
    add	r1, r6, #0
    movs	r2, #4
    bl	LoadDataInWordChuncks
    add	r0, r6, #0
    add	r1, r4, #0
    movs	r2, #4
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    mov	r1, sp
    movs	r2, #4
    bl	LoadDataInWordChuncks
.L_skip_7:
    add	r4, #4
    add	r5, #1
    cmp	r5, r9
    blt	.L_loop_4
.L_skip_6:
    movs	r0, #1
.L_skip_2:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
