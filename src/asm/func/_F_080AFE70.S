.file "_F_080AFE70.S"
.thumb
F_080AFE70:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    movs	r0, #0
    str	r0, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    ldr	r0, =CARD_LIST_HALF_SIZE
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    ldr	r4, =CardListData
    add	r0, r0, r4
    str	r0, [sp, #8]
    lsl	r0, r6, #2
    ldr	r3, [sp, #8]
    add	r7, r3, r0
    mov	r0, r9
    add	r1, r6, #0
    bl	GetCardListCard
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    ldr	r0, =0x0000E189
    add	r4, r4, r0
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #25
    lsr	r0, r0, #28
    cmp	r0, #5
    bls	.L_skip
    b	.L_case_3
.L_skip:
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
    .word .L_case_6
.L_case:
    movs	r1, #1
    str	r1, [sp, #0]
    b	.L_skip_2
.L_case_2:
    ldr	r2, [sp, #8]
    ldr	r3, =0x000070BC
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #0
    beq	.L_skip_3
    cmp	r0, #1
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    movs	r0, #1
    str	r0, [sp, #0]
    ldr	r0, [r7, #0]
    lsl	r0, r0, #13
    lsr	r5, r0, #24
    cmp	r5, #99
    bls	.L_skip_6
    movs	r5, #99
.L_skip_6:
    movs	r1, #2
    str	r1, [sp, #4]
    mov	r0, r9
    add	r0, #1
    ldr	r2, [sp, #0]
    and	r0, r2
    mov	r1, r8
    bl	GetCardLocationInList
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    b	.L_skip_5
.L_skip_4:
    ldr	r0, [r7, #0]
    lsl	r1, r0, #11
    lsr	r1, r1, #30
    mov	sl, r1
    lsr	r0, r0, #11
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r0, r5, #0
    bl	DrawHeaderMarks
    b	.L_case_3
.L_case_4:
    movs	r0, #0
    mov	r1, r8
    bl	GetCardLocationInList
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    movs	r0, #1
    mov	r1, r8
    bl	GetCardLocationInList
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    add	r0, r5, #0
    mov	r1, sl
    bl	DrawHeaderMarks
    b	.L_case_3
.L_case_5:
    movs	r3, #1
    str	r3, [sp, #0]
.L_skip_2:
    ldr	r0, [r7, #0]
    lsl	r0, r0, #13
    lsr	r5, r0, #24
    cmp	r5, #99
    bls	.L_skip_5
    movs	r5, #99
    b	.L_skip_5
.L_case_6:
    add	r0, r6, #0
    bl	F_080888C0
    b	.L_case_3
.L_skip_5:
    ldr	r2, =CardListScreen + 0xC8C
    ldr	r0, [sp, #0]
    cmp	r0, #0
    bne	.L_skip_7
    add	r0, r2, #0
    movs	r1, #6
    bl	FastClearMemory
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, [sp, #0]
    add	r0, #167
    ldr	r3, =0xFFFF9000
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    add	r2, #2
    add	r0, r2, #0
    add	r1, r5, #0
    movs	r2, #2
    movs	r3, #0
    bl	WriteNumberToMap
.L_skip_8:
    ldr	r2, =CardListScreen + 0xCCC
    ldr	r0, [sp, #4]
    cmp	r0, #0
    bne	.L_skip_9
    add	r0, r2, #0
    movs	r1, #6
    bl	FastClearMemory
    b	.L_skip_10
    .ltorg
.L_skip_9:
    ldr	r0, [sp, #4]
    add	r0, #167
    ldr	r3, =0xFFFF9000
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    add	r2, #2
    add	r0, r2, #0
    mov	r1, sl
    movs	r2, #2
    movs	r3, #0
    bl	WriteNumberToMap
.L_skip_10:
    ldr	r0, =SysState
    movs	r2, #242
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_case_3
    ldr	r0, =CopyCardListMaps+1
    str	r0, [r1, #0]
.L_case_3:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
