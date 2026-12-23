.file "findCardInZones.S"
.thumb
FindCardInZones:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #36
    str	r1, [sp, #4]
    ldr	r1, [sp, #68]
    ldr	r4, [sp, #72]
    ldr	r5, [sp, #76]
    mov	r9, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #8]
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	sl, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #12]
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    str	r4, [sp, #16]
    movs	r0, #0
    mov	r8, r0
    cmp	r5, #0
    beq	.L_skip
    movs	r0, #255
    strb	r0, [r5, #0]
.L_skip:
    movs	r1, #0
    str	r1, [sp, #20]
.L_loop_4:
    ldr	r0, [sp, #8]
    ldr	r2, [sp, #20]
    asr	r0, r2
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    movs	r7, #1
    ldr	r1, =Duelist
    movs	r0, #11
    add	r3, r2, #0
    mul	r3, r0
    str	r3, [sp, #32]
    ldr	r5, =TargetSelect
    add	r5, r3, r5
    str	r5, [sp, #28]
    ldr	r0, =TargetSelect - Duelist + TargetSelect_field + 0xA
    add	r1, r1, r0
    add	r1, r3, r1
    str	r1, [sp, #24]
.L_loop_3:
    add	r0, r7, #0
    mov	r1, sl
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    cmp	r7, #32
    beq	.L_skip_5
    cmp	r7, #32
    bgt	.L_skip_6
    cmp	r7, #1
    beq	.L_skip_7
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #128
    lsl	r0, r0, #3
    cmp	r7, r0
    beq	.L_skip_8
    b	.L_skip_4
.L_skip_7:
    movs	r6, #0
    ldr	r2, [sp, #32]
    ldr	r3, =TargetSelect
    add	r5, r2, r3
.L_loop:
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_skip_9
    ldr	r0, [sp, #4]
    cmp	r4, r0
    beq	.L_skip_9
    add	r0, r4, #0
    ldr	r1, [sp, #0]
    mov	r2, sl
    ldr	r3, [sp, #12]
    bl	CardMatchesFilter
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_9
    movs	r1, #1
    add	r8, r1
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_10
    strb	r4, [r2, #0]
.L_skip_10:
    ldr	r3, [sp, #16]
    cmp	r3, #0
    bne	.L_skip_11
.L_skip_9:
    add	r5, #1
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    b	.L_skip_4
    .ltorg
.L_skip_5:
    movs	r6, #5
    ldr	r5, [sp, #28]
    add	r5, #5
.L_loop_2:
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_skip_12
    ldr	r0, [sp, #4]
    cmp	r4, r0
    beq	.L_skip_12
    add	r0, r4, #0
    ldr	r1, [sp, #0]
    mov	r2, sl
    ldr	r3, [sp, #12]
    bl	CardMatchesFilter
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_12
    movs	r1, #1
    add	r8, r1
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_13
    strb	r4, [r2, #0]
.L_skip_13:
    ldr	r3, [sp, #16]
    cmp	r3, #0
    bne	.L_skip_11
.L_skip_12:
    add	r5, #1
    add	r6, #1
    cmp	r6, #9
    ble	.L_loop_2
    b	.L_skip_4
.L_skip_8:
    ldr	r5, [sp, #24]
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_skip_4
    ldr	r0, [sp, #4]
    cmp	r4, r0
    beq	.L_skip_4
    add	r0, r4, #0
    ldr	r1, [sp, #0]
    mov	r2, sl
    ldr	r3, [sp, #12]
    bl	CardMatchesFilter
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    movs	r1, #1
    add	r8, r1
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_14
    strb	r4, [r2, #0]
.L_skip_14:
    ldr	r3, [sp, #16]
    cmp	r3, #0
    beq	.L_skip_4
.L_skip_11:
    movs	r0, #1
    b	.L_skip_15
.L_skip_4:
    cmp	r7, #1
    beq	.L_skip_16
    cmp	r7, #32
    beq	.L_skip_17
    b	.L_skip_3
.L_skip_16:
    movs	r7, #32
    b	.L_loop_3
.L_skip_17:
    movs	r7, #128
    lsl	r7, r7, #3
    b	.L_loop_3
.L_skip_3:
    ldr	r5, [sp, #20]
    add	r5, #1
    str	r5, [sp, #20]
    cmp	r5, #1
    bgt	.L_skip_18
    b	.L_loop_4
.L_skip_18:
    mov	r0, r8
.L_skip_15:
    add	sp, #36
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
