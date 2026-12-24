.file "closeListScrollBar.S"
.thumb
CloseListScrollBar:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r7, r5, #0
    ldr	r2, .L_pool
    ldr	r0, .L_pool_2
    add	r0, r0, r2
    mov	r8, r0
    ldr	r0, [r0, #0]
    lsl	r3, r0, #13
    lsr	r1, r3, #28
    ldr	r0, .L_pool_3
    mul	r1, r0
    add	r1, r1, r2
    ldr	r4, .L_pool_4
    add	r0, r1, r4
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r6, #150
    lsl	r6, r6, #5
    add	r1, r1, r6
    add	r1, r1, r0
    ldrh	r4, [r1, #0]
    ldr	r1, .L_pool_5
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r6, .L_pool_6
    mov	r9, r6
    add	r0, r9
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    mov	sl, r2
    add	r6, r1, #0
    cmp	r0, #0
    bge	.L_skip
    ldr	r1, .L_pool_7
    add	r0, r6, r1
    movs	r2, #30
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #2
    beq	.L_skip_2
    movs	r1, #14
    cmp	r2, #6
    bne	.L_skip_3
    movs	r1, #9
    b	.L_skip_3
.L_pool:
    .word CardListData
.L_pool_2:
    .word 0x0000E188
.L_pool_3:
    .word 0x000070C4
.L_pool_4:
    .word 0x000070C0
.L_pool_5:
    .word CardListScreen
.L_pool_6:
    .word 0x00001804
.L_pool_7:
    .word 0x0000180C
.L_skip_2:
    movs	r1, #7
.L_skip_3:
    lsl	r5, r1, #2
    add	r0, r5, r1
    cmp	r7, r0
    bge	.L_skip_4
    ldr	r0, .L_pool_8
    add	r0, sl
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r2, .L_pool_9
    add	r0, r0, r2
    ldr	r1, [r0, #0]
    ldr	r2, .L_pool_10
    and	r1, r2
    str	r1, [r0, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_8:
    .word 0x0000E188
.L_pool_9:
    .word 0x00001804
.L_pool_10:
    .word 0xFFFC003F
.L_skip_4:
    ldr	r0, .L_pool_1
    add	r0, sl
    ldr	r4, [r0, #0]
    lsl	r4, r4, #13
    lsr	r4, r4, #28
    lsl	r4, r4, #2
    add	r4, r4, r6
    add	r0, r7, #0
    bl	__umodsi3
    add	r0, r5, r0
    sub	r0, r7, r0
    ldr	r3, .L_pool_12
    add	r4, r4, r3
    lsl	r0, r0, #20
    lsr	r0, r0, #14
    ldr	r1, [r4, #0]
    ldr	r2, .L_pool_13
    and	r1, r2
    orr	r1, r0
    str	r1, [r4, #0]
.L_skip_5:
    ldr	r0, .L_pool_11
    add	r0, sl
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r2, r0, #28
    lsl	r2, r2, #2
    add	r2, r2, r6
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r4, .L_pool_12
    add	r0, r0, r4
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #20
    sub	r1, r7, r1
    ldr	r0, .L_pool_14
    add	r2, r2, r0
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, .L_pool_15
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_6
.L_pool_11:
.L_pool_1:
    .word 0x0000E188
.L_pool_12:
    .word 0x00001804
.L_pool_13:
    .word 0xFFFC003F
.L_pool_14:
    .word 0x00001806
.L_pool_15:
    .word 0xFFFFFC03
.L_skip:
    cmp	r5, #5
    bcs	.L_skip_7
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    add	r0, r9
    ldr	r1, [r0, #0]
    ldr	r2, .L_pool_16
    and	r1, r2
    str	r1, [r0, #0]
    mov	r4, r8
    ldr	r1, [r4, #0]
    lsl	r1, r1, #13
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r6
    ldr	r0, .L_pool_17
    add	r1, r1, r0
    movs	r2, #255
    and	r2, r5
    lsl	r2, r2, #2
    ldr	r0, .L_pool_18
    ldrh	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strh	r0, [r1, #0]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_16:
    .word 0xFFFC003F
.L_pool_17:
    .word 0x00001806
.L_pool_18:
    .word 0xFFFFFC03
.L_skip_7:
    sub	r0, r4, r5
    cmp	r0, #5
    bgt	.L_skip_8
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r4, .L_pool_19
    add	r0, r0, r4
    ldr	r1, .L_pool_20
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r2, #16
    orr	r1, r2
    strh	r1, [r0, #0]
    mov	r3, r8
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r3, r0, #28
    lsl	r3, r3, #2
    add	r3, r3, r6
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    add	r0, r0, r4
    ldrh	r4, [r0, #0]
    lsr	r0, r4, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r0, r5, r0
    b	.L_skip_9
.L_pool_19:
    .word 0x00001806
.L_pool_20:
    .word 0xFFFFFC03
.L_skip_8:
    lsr	r4, r3, #28
    lsl	r4, r4, #2
    add	r4, r4, r6
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r5, .L_pool_21
    add	r0, r0, r5
    ldrh	r1, [r0, #0]
    lsr	r0, r1, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r1, #5
    bl	__umodsi3
    add	r4, r4, r5
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #2
    ldr	r1, .L_pool_22
    ldrh	r2, [r4, #0]
    and	r1, r2
    orr	r1, r0
    strh	r1, [r4, #0]
    mov	r3, r8
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r3, r0, #28
    lsl	r3, r3, #2
    add	r3, r3, r6
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r4, [r0, #0]
    lsr	r0, r4, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r0, r7, r0
.L_skip_9:
    add	r3, r9
    lsl	r0, r0, #20
    lsr	r0, r0, #14
    ldr	r1, [r3, #0]
    ldr	r2, .L_pool_23
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
.L_skip_6:
    ldr	r0, .L_pool_24
    add	r1, r6, r0
    movs	r0, #63
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, .L_pool_25
    add	r0, sl
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_10
    ldr	r3, .L_pool_26
    add	r1, r6, r3
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    bl	F_080AE8F4
    b	.L_skip_12
.L_pool_21:
    .word 0x00001806
.L_pool_22:
    .word 0xFFFFFC03
.L_pool_23:
    .word 0xFFFC003F
.L_pool_24:
    .word 0x00001818
.L_pool_25:
    .word 0x0000E188
.L_pool_26:
    .word 0x00001808
.L_skip_11:
    bl	F_080B31B4
    b	.L_skip_12
.L_skip_10:
    ldr	r4, .L_pool_27
    add	r1, r6, r4
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
    bl	F_080AE6A0
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_27:
    .word 0x00001804
.L_skip_13:
    bl	F_080B3150
.L_skip_12:
    bl	ShowCardAtCursor
    movs	r0, #5
    bl	SetCardMotion
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
