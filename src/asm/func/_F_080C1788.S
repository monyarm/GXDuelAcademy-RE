.file "_F_080C1788.S"
.thumb
F_080C1788:
    push	{r4, r5, r6, r7, lr}
    ldr	r7, =CardListData
    ldr	r6, =CardListScreen
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r7, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r4, =0x00001804
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    mov	ip, r0
    movs	r2, #5
    ldr	r5, =CardListHalf_unk_70C0_0
    add	r0, r7, r5
    ldr	r0, [r0, #0]
    lsl	r1, r0, #12
    lsr	r0, r1, #24
    lsl	r0, r0, #1
    movs	r5, #150
    lsl	r5, r5, #5
    add	r3, r7, r5
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #4
    bhi	.L_skip
    lsr	r0, r1, #24
    lsl	r0, r0, #1
    add	r0, r0, r3
    ldrh	r2, [r0, #0]
.L_skip:
    add	r0, r6, r4
    ldrb	r1, [r0, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    lsl	r1, r1, #27
    lsr	r0, r1, #28
    cmp	r0, r2
    bhi	.L_skip_2
    add	r2, r0, #0
.L_skip_2:
    cmp	r2, #0
    beq	.L_return
    movs	r6, #128
    lsl	r6, r6, #14
    mov	r0, ip
    lsl	r4, r0, #1
    add	r5, r2, #0
.L_loop:
    ldr	r1, =CardListHalf_unk_70C0_0
    add	r0, r7, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    add	r0, r4, r0
    ldr	r2, =CardListHalf_unk_12E8
    add	r1, r7, r2
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #2
    add	r0, r7, r0
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_3
    lsl	r2, r0, #1
    movs	r0, #180
    lsl	r0, r0, #2
    add	r2, r2, r0
    movs	r1, #224
    lsl	r1, r1, #6
    add	r0, r1, #0
    orr	r2, r0
    add	r0, r6, #0
    movs	r1, #64
    bl	AddOamEntry
.L_skip_3:
    movs	r2, #128
    lsl	r2, r2, #13
    add	r6, r6, r2
    add	r4, #2
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
