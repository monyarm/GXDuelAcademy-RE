.file "_F_080BF8FC.S"
.thumb
F_080BF8FC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    ldr	r0, =CardListData
    mov	r8, r0
    movs	r7, #0
    ldr	r1, =SaveData
    ldr	r2, =UnkRam_0200384D - SaveData
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #6
    str	r0, [sp, #0]
    movs	r0, #0
    mov	r9, r0
    mov	sl, r1
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    ldrh	r0, [r4, #0]
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r2, [sp, #0]
    lsl	r1, r2, #1
    add	r0, r4, #2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    cmp	r6, #0
    beq	.L_skip_2
    lsl	r5, r7, #2
    add	r5, r8
    sub	r3, r0, #1
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    ldr	r1, =0x000007FF
    add	r0, r1, #0
    add	r1, r6, #0
    and	r1, r0
    ldr	r2, =0xFFFFF800
    add	r0, r2, #0
    ldrh	r2, [r5, #0]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    movs	r0, #3
    add	r1, r3, #0
    and	r1, r0
    lsl	r1, r1, #3
    movs	r2, #25
    neg	r2, r2
    add	r0, r2, #0
    ldrb	r2, [r5, #2]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #2]
    lsl	r0, r3, #1
    movs	r1, #150
    lsl	r1, r1, #5
    add	r1, r8
    add	r1, r1, r0
    ldrh	r2, [r1, #0]
    add	r0, r2, #1
    strh	r0, [r1, #0]
    lsl	r2, r2, #16
    lsr	r2, r2, #15
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    add	r2, r2, r0
    ldr	r0, =CardListHalf_unk_12E8
    add	r0, r8
    add	r0, r0, r2
    strh	r7, [r0, #0]
    mov	r1, sl
    ldrb	r1, [r1, #1]
    lsl	r0, r1, #26
    lsr	r0, r0, #27
    add	r1, r6, #0
    bl	CountCardInMainDeck
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    mov	r2, sl
    ldrb	r2, [r2, #1]
    lsl	r0, r2, #26
    lsr	r0, r0, #27
    add	r1, r6, #0
    bl	CountCardInSideDeck
    add	r4, r4, r0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    movs	r0, #255
    and	r4, r0
    lsl	r4, r4, #11
    ldr	r0, [r5, #0]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    orr	r0, r4
    str	r0, [r5, #0]
    add	r0, r7, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
.L_skip_2:
    movs	r0, #1
    add	r9, r0
.L_skip:
    mov	r1, r9
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    bl	GetBanlistEntry
    add	r4, r0, #0
    cmp	r4, #0
    bne	.L_loop
    ldr	r0, =CardListHalf_count
    add	r0, r8
    strh	r7, [r0, #0]
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
