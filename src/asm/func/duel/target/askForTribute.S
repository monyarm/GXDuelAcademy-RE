.file "askForTribute.S"
.thumb
AskForTribute:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r5, r2, #16
    lsl	r0, r1, #8
    lsr	r4, r0, #24
    lsr	r1, r1, #24
    mov	r9, r1
    ldr	r7, =Duelist
    ldr	r0, =0x00005654
    add	r0, r0, r7
    mov	r8, r0
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
.L_loop:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r7, r5, #0
    add	r0, r6, #0
    add	r1, r4, #0
    mov	r2, r9
    add	r3, r7, #0
    bl	CountOtherTributableMonsters
    cmp	r0, #0
    beq	.L_loop
    cmp	r6, #0
    beq	.L_skip_3
    ldr	r0, =0x0000270F
    mov	r1, r9
    add	r2, r5, #0
    add	r3, r4, #0
    bl	FindWeakestTributeForAi
    add	r1, r0, #0
    cmp	r1, #255
    beq	.L_loop
    add	r0, r6, #0
    add	r2, r7, #0
    bl	TributeCard
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =str_select_monster_to_offer_as_a_tribute
    bl	AskQuestion
    b	.L_skip_4
    .ltorg
.L_skip_2:
    movs	r0, #240
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r1, =0x00005668
    add	r0, r7, r1
    ldrb	r1, [r0, #0]
    cmp	r1, r4
    beq	.L_skip_6
    add	r2, r5, #0
    add	r0, r6, #0
    bl	TributeCard
.L_skip_4:
    mov	r1, r8
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #3
    bl	PlaySfx
.L_skip_5:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
