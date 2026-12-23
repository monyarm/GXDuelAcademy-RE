.file "addCardToSideDeck.S"
.thumb
AddCardToSideDeck:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    add	r6, r4, #0
    cmp	r4, #0
    beq	.L_skip
    add	r0, r4, #0
    bl	IsFusionMonster
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r6, =SaveData
    lsl	r0, r5, #3
    add	r0, r0, r5
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r1, =0x00004B08
    add	r3, r0, r1
    ldrb	r2, [r3, #0]
    lsl	r0, r2, #25
    lsr	r0, r0, #25
    ldr	r1, [r3, #0]
    lsl	r2, r1, #14
    lsr	r1, r2, #25
    add	r0, r0, r1
    cmp	r0, #98
    bgt	.L_skip
    add	r0, r1, #0
    lsl	r0, r0, #1
    movs	r1, #198
    mul	r1, r5
    add	r0, r0, r1
    ldr	r2, =SaveData_fusion_decks
    add	r1, r6, r2
    add	r0, r0, r1
    strh	r4, [r0, #0]
    ldr	r2, [r3, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #11
    ldr	r0, =0xFFFC07FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r2, .L_pool_1
    lsl	r0, r5, #3
    add	r0, r0, r5
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r4, =0x00004B08
    add	r3, r0, r4
    ldrh	r0, [r3, #0]
    lsl	r1, r0, #21
    lsr	r0, r1, #28
    cmp	r0, #14
    bhi	.L_skip
    lsl	r0, r0, #1
    movs	r1, #198
    mul	r1, r5
    add	r0, r0, r1
    ldr	r4, =0x00003E88
    add	r1, r2, r4
    add	r0, r0, r1
    strh	r6, [r0, #0]
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #21
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =0xFFFFF87F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
.L_skip_3:
    bl	UpdateHeadChecksum
    movs	r0, #1
    b	.L_return
    .hword 0x0000
.L_pool_1:
    .word SaveData
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
