.file "createSprites.S"
.thumb
CreateSprites:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #44
    add	r6, r0, #0
    movs	r0, #0
    mov	sl, r0
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    lsl	r0, r2, #16
    lsr	r0, r0, #16
    str	r0, [sp, #4]
    lsr	r2, r2, #16
    str	r2, [sp, #8]
    lsl	r0, r3, #16
    lsr	r0, r0, #16
    str	r0, [sp, #12]
    lsr	r3, r3, #16
    str	r3, [sp, #16]
    movs	r7, #3
    mov	r9, r2
    lsr	r1, r1, #16
    str	r1, [sp, #20]
    cmp	r2, #0
    bgt	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r0, #1
    lsl	r0, r7
    cmp	r9, r0
    bge	.L_skip_3
    movs	r1, #1
.L_loop:
    sub	r7, #1
    add	r0, r1, #0
    lsl	r0, r7
    cmp	r9, r0
    blt	.L_loop
.L_skip_3:
    movs	r5, #3
    ldr	r4, [sp, #4]
    ldr	r3, [sp, #0]
    cmp	r4, #0
    ble	.L_skip_4
    ldr	r1, [sp, #8]
    mov	r2, r9
    sub	r0, r1, r2
    lsl	r1, r0, #4
    str	r1, [sp, #28]
    lsl	r0, r0, #5
    str	r0, [sp, #32]
    lsl	r2, r7, #2
    mov	r8, r2
    ldr	r0, [sp, #20]
    lsl	r0, r0, #16
    str	r0, [sp, #24]
.L_loop_4:
    movs	r0, #1
    lsl	r0, r5
    mov	r1, sl
    add	r1, #1
    str	r1, [sp, #36]
    cmp	r4, r0
    bge	.L_skip_5
    movs	r1, #1
.L_loop_2:
    sub	r5, #1
    add	r0, r1, #0
    lsl	r0, r5
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_5:
    ldr	r2, =sprite_shapes
    mov	sl, r2
    ldr	r0, =0x0000FFFF
    mov	ip, r0
    lsl	r2, r7, #2
.L_loop_3:
    add	r0, r2, r5
    lsl	r0, r0, #1
    add	r0, sl
    add	r1, r2, #0
    ldrh	r0, [r0, #0]
    cmp	r0, ip
    bne	.L_skip_6
    cmp	r5, #1
    ble	.L_skip_7
    sub	r5, #1
    b	.L_loop_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    cmp	r7, #1
    ble	.L_skip_6
    sub	r2, r1, #4
    movs	r1, #4
    neg	r1, r1
    add	r8, r1
    sub	r7, #1
    b	.L_loop_3
.L_skip_6:
    cmp	r6, #0
    beq	.L_skip_8
    movs	r0, #128
    lsl	r0, r0, #6
    ldr	r2, [sp, #76]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_9
    lsl	r0, r3, #16
    asr	r0, r0, #16
    ldr	r1, [sp, #4]
    sub	r2, r1, r4
    ldr	r1, [sp, #12]
    add	r2, r1, r2
    ldr	r1, [sp, #28]
    b	.L_skip_10
.L_skip_9:
    lsl	r0, r3, #16
    asr	r0, r0, #16
    ldr	r1, [sp, #4]
    sub	r2, r1, r4
    ldr	r1, [sp, #12]
    add	r2, r1, r2
    ldr	r1, [sp, #32]
.L_skip_10:
    add	r2, r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	sl, r2
    ldr	r2, [sp, #24]
    asr	r1, r2, #16
    mov	r2, sl
    str	r3, [sp, #40]
    bl	AllocateSprite
    str	r0, [r6, #0]
    ldr	r3, [sp, #40]
    ldr	r0, [r6, #0]
    mov	sl, r0
    ldr	r1, =sprite_shapes
    mov	r2, r8
    add	r0, r2, r5
    lsl	r0, r0, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    mov	r1, sl
    strh	r0, [r1, #10]
    ldr	r1, [r6, #0]
    ldr	r2, [sp, #16]
    lsl	r2, r2, #4
    mov	sl, r2
    movs	r0, #15
    ldrb	r2, [r1, #9]
    and	r0, r2
    mov	r2, sl
    orr	r0, r2
    strb	r0, [r1, #9]
    ldmia	r6!, {r1}
    ldr	r0, [sp, #76]
    ldrh	r2, [r1, #12]
    orr	r0, r2
    strh	r0, [r1, #12]
.L_skip_8:
    ldr	r0, [sp, #36]
    mov	sl, r0
    movs	r0, #1
    lsl	r0, r5
    sub	r4, r4, r0
    lsl	r0, r0, #3
    add	r3, r3, r0
    cmp	r4, #0
    bgt	.L_loop_4
.L_skip_4:
    movs	r0, #1
    lsl	r0, r7
    mov	r1, r9
    sub	r1, r1, r0
    mov	r9, r1
    lsl	r0, r0, #3
    ldr	r2, [sp, #20]
    add	r2, r2, r0
    str	r2, [sp, #20]
    cmp	r1, #0
    ble	.L_skip_2
    b	.L_skip
.L_skip_2:
    mov	r0, sl
    add	sp, #44
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
