.file "_F_080BB070.S"
.thumb
F_080BB070:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r6, =CardListData
    movs	r4, #0
    ldr	r1, =CardListHalf_unk_70BE_0
    add	r0, r6, r1
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bge	.L_skip
    add	r5, r6, #0
.L_loop:
    movs	r0, #0
    add	r1, r4, #0
    bl	GetCardListCard
    cmp	r0, r7
    bne	.L_skip_2
    ldr	r2, [r5, #0]
    lsl	r1, r2, #13
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #11
    ldr	r0, =0xFFF807FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #0]
    lsl	r0, r4, #16
    b	.L_skip_3
    .ltorg
.L_skip_2:
    add	r5, #4
    add	r4, #1
    ldr	r2, =CardListHalf_unk_70BE_0
    add	r0, r6, r2
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    ldr	r4, =CardListHalf_unk_70BE_0
    add	r3, r6, r4
    ldrh	r1, [r3, #0]
    add	r0, r1, #1
    strh	r0, [r3, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #14
    add	r1, r6, r1
    movs	r0, #25
    neg	r0, r0
    ldrb	r2, [r1, #2]
    and	r0, r2
    strb	r0, [r1, #2]
    ldr	r4, =0x000007FF
    add	r0, r4, #0
    add	r2, r7, #0
    and	r2, r0
    ldr	r0, =0xFFFFF800
    ldrh	r4, [r1, #0]
    and	r0, r4
    orr	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, [r1, #0]
    ldr	r2, =0xFFF807FF
    and	r0, r2
    movs	r2, #128
    lsl	r2, r2, #4
    orr	r0, r2
    str	r0, [r1, #0]
    ldrh	r0, [r3, #0]
    sub	r0, #1
    lsl	r0, r0, #16
.L_skip_3:
    lsr	r0, r0, #16
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
