.file "_F_080AF39C.S"
.thumb
F_080AF39C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r8, r1
    add	r0, r5, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    ldr	r2, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    ldr	r3, =CARD_LIST_HALF_SIZE
    mul	r0, r3
    add	r0, r0, r2
    ldr	r4, =0x000070C0
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    lsr	r1, r1, #28
    mul	r1, r3
    add	r0, r0, r1
    movs	r3, #150
    lsl	r3, r3, #5
    add	r1, r2, r3
    add	r0, r0, r1
    ldrh	r6, [r0, #0]
    ldr	r1, =CardListScreen
    ldr	r4, =CardListScreen_unk_180C_0
    add	r0, r1, r4
    movs	r3, #30
    ldrb	r0, [r0, #0]
    and	r3, r0
    mov	sl, r1
    cmp	r3, #2
    beq	.L_skip
    movs	r4, #14
    cmp	r3, #6
    bne	.L_skip_2
    movs	r4, #9
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r4, #7
.L_skip_2:
    lsl	r0, r4, #2
    add	r0, r0, r4
    add	r7, r0, #0
    cmp	r5, #0
    beq	.L_return
    cmp	r6, r0
    bcs	.L_skip_3
    movs	r5, #0
    mov	r8, r9
    b	.L_skip_4
.L_skip_3:
    sub	r0, r6, r5
    cmp	r0, r7
    bgt	.L_skip_5
    add	r0, r6, r4
    sub	r0, #1
    add	r1, r4, #0
    bl	__divsi3
    mul	r0, r4
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    sub	r0, r6, r7
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    mov	r1, r9
    sub	r0, r1, r5
    b	.L_skip_6
.L_skip_5:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	__umodsi3
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    add	r0, r5, #0
    add	r1, r4, #0
    bl	__udivsi3
    mul	r0, r4
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    mov	r3, r9
    sub	r0, r3, r5
.L_skip_6:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
.L_skip_4:
    ldr	r4, =CardListData
    ldr	r0, =2 * CARD_LIST_HALF_SIZE
    add	r3, r4, r0
    ldr	r1, [r3, #0]
    lsl	r1, r1, #13
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, sl
    ldr	r4, =0x00001806
    add	r1, r1, r4
    movs	r2, #255
    mov	r0, r8
    and	r2, r0
    lsl	r2, r2, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r4, [r1, #0]
    and	r0, r4
    orr	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, sl
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldr	r1, =0x00000FFF
    and	r5, r1
    lsl	r3, r5, #6
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    orr	r1, r3
    str	r1, [r0, #0]
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
