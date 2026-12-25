.file "drawSprites.S"
.thumb
DrawSprites:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #4
    ldr	r0, =SysState
    movs	r1, #234
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	r9, r0
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r0, #1
    mov	r2, r9
    ldrh	r2, [r2, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    mov	r3, r9
    add	r3, #2
    add	r1, r3, #0
    movs	r2, #0
    movs	r0, #128
    lsl	r0, r0, #1
    add	r0, r9
.L_loop:
    strh	r2, [r0, #0]
    sub	r0, #2
    cmp	r0, r1
    bge	.L_loop
    movs	r2, #161
    lsl	r2, r2, #3
    add	r2, r9
    add	r4, r3, #0
    movs	r7, #127
.L_loop_2:
    ldrh	r6, [r2, #20]
    lsl	r0, r6, #1
    add	r0, r4, r0
    ldrh	r1, [r0, #0]
    add	r1, #1
    strh	r1, [r0, #0]
    sub	r7, #1
    add	r2, #28
    cmp	r7, #0
    bge	.L_loop_2
    add	r1, r3, #0
    movs	r7, #126
.L_loop_3:
    ldrh	r2, [r1, #2]
    ldrh	r4, [r1, #0]
    add	r0, r2, r4
    strh	r0, [r1, #2]
    add	r1, #2
    sub	r7, #1
    cmp	r7, #0
    bge	.L_loop_3
    ldr	r2, =0x000012EC
    add	r2, r9
    movs	r7, #127
    add	r4, r3, #0
    ldr	r6, =0x0000FFFF
    add	r5, r6, #0
    ldr	r3, =0x00001308
    add	r3, r9
.L_loop_4:
    ldrh	r0, [r2, #20]
    lsl	r1, r0, #1
    add	r1, r4, r1
    ldrh	r0, [r1, #0]
    sub	r0, #1
    strh	r0, [r1, #0]
    and	r0, r5
    lsl	r0, r0, #2
    add	r0, r3, r0
    str	r2, [r0, #0]
    sub	r7, #1
    sub	r2, #28
    cmp	r7, #0
    bge	.L_loop_4
    ldr	r1, =0x00001308
    add	r1, r9
    mov	r8, r1
    movs	r7, #0
    ldr	r0, [r1, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_5:
    mov	r3, r8
    ldr	r2, [r3, #0]
    ldr	r6, =0x00003F30
    ldrh	r4, [r2, #12]
    and	r6, r4
    mov	r0, r9
    ldrh	r1, [r0, #0]
    movs	r0, #2
    and	r0, r1
    add	r4, r2, #0
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #128
    lsl	r0, r0, #5
    orr	r0, r6
    b	.L_skip_6
    .ltorg
.L_skip_5:
    lsl	r0, r6, #16
    lsr	r0, r0, #16
.L_skip_6:
    add	r6, r0, #0
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #128
    lsl	r0, r0, #3
    orr	r0, r6
    b	.L_skip_8
.L_skip_7:
    lsl	r0, r6, #16
    lsr	r0, r0, #16
.L_skip_8:
    add	r6, r0, #0
    add	r5, r4, #0
    ldr	r0, [r5, #24]
    cmp	r0, #0
    beq	.L_skip_9
    movs	r1, #128
    lsl	r1, r1, #5
    and	r6, r1
    lsl	r0, r6, #16
    lsr	r0, r0, #16
    neg	r0, r0
    asr	r3, r0, #31
    movs	r0, #4
    and	r3, r0
    ldrh	r5, [r5, #12]
    and	r1, r5
    cmp	r1, #0
    beq	.L_skip_10
    orr	r3, r0
.L_skip_10:
    lsl	r0, r3, #16
    lsr	r0, r0, #16
    add	r3, r0, #0
    movs	r0, #128
    lsl	r0, r0, #5
    ldrh	r1, [r4, #12]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    movs	r0, #4
    orr	r0, r3
    b	.L_skip_12
.L_skip_11:
    lsl	r0, r3, #16
    lsr	r0, r0, #16
.L_skip_12:
    add	r3, r0, #0
    movs	r0, #16
    ldrh	r2, [r4, #12]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_13
    movs	r0, #1
    orr	r0, r3
    b	.L_skip_14
.L_skip_13:
    lsl	r0, r3, #16
    lsr	r0, r0, #16
.L_skip_14:
    add	r3, r0, #0
    movs	r0, #32
    ldrh	r6, [r4, #12]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_15
    movs	r2, #2
    orr	r2, r3
    b	.L_skip_16
.L_skip_15:
    lsl	r0, r3, #16
    lsr	r2, r0, #16
.L_skip_16:
    ldr	r5, [r4, #24]
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r1, [r4, #12]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_17
    ldrh	r3, [r4, #2]
    lsl	r1, r3, #16
    ldrh	r6, [r4, #0]
    orr	r1, r6
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldrh	r4, [r4, #20]
    lsr	r3, r4, #5
    movs	r0, #3
    and	r3, r0
    add	r0, r5, #0
    bl	ObjAnimeDraw
    b	.L_skip_18
.L_skip_17:
    ldrh	r0, [r4, #2]
    lsl	r1, r0, #16
    ldrh	r3, [r4, #0]
    orr	r1, r3
    ldrh	r6, [r4, #20]
    lsr	r3, r6, #5
    movs	r0, #3
    and	r3, r0
    ldrh	r6, [r4, #16]
    lsl	r0, r6, #16
    ldrh	r4, [r4, #18]
    orr	r0, r4
    str	r0, [sp, #0]
    add	r0, r5, #0
    bl	F_080E4C20
    b	.L_skip_18
.L_skip_9:
    ldrh	r1, [r5, #12]
    movs	r0, #128
    lsl	r0, r0, #6
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
    ldrh	r1, [r5, #0]
    ldrh	r2, [r5, #4]
    sub	r0, r1, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrh	r3, [r5, #2]
    ldrh	r4, [r5, #6]
    sub	r1, r3, r4
    lsl	r1, r1, #16
    orr	r0, r1
    ldrh	r1, [r5, #10]
    orr	r6, r1
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    ldrh	r3, [r5, #20]
    lsr	r2, r3, #5
    movs	r3, #3
    and	r2, r3
    lsl	r2, r2, #10
    ldrh	r5, [r5, #8]
    lsl	r3, r5, #20
    lsr	r3, r3, #20
    orr	r2, r3
    bl	AddOamEntry8bpp
    b	.L_skip_18
.L_skip_19:
    movs	r0, #128
    lsl	r0, r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_20
    ldrh	r4, [r5, #0]
    ldrh	r1, [r5, #4]
    sub	r0, r4, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrh	r2, [r5, #2]
    ldrh	r3, [r5, #6]
    sub	r1, r2, r3
    lsl	r1, r1, #16
    orr	r0, r1
    ldrh	r4, [r5, #10]
    orr	r6, r4
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    ldrb	r6, [r5, #9]
    lsr	r2, r6, #4
    lsl	r2, r2, #12
    ldrh	r4, [r5, #20]
    lsr	r3, r4, #5
    movs	r4, #3
    and	r3, r4
    lsl	r3, r3, #10
    orr	r2, r3
    ldrh	r5, [r5, #8]
    lsl	r3, r5, #20
    lsr	r3, r3, #20
    orr	r2, r3
    bl	AddOamEntry
    b	.L_skip_18
.L_skip_20:
    ldrh	r1, [r4, #0]
    ldrh	r2, [r4, #4]
    sub	r0, r1, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrh	r3, [r4, #2]
    ldrh	r2, [r4, #6]
    sub	r1, r3, r2
    lsl	r1, r1, #16
    orr	r0, r1
    movs	r1, #252
    lsl	r1, r1, #6
    and	r6, r1
    ldrh	r3, [r4, #10]
    orr	r6, r3
    ldrb	r1, [r4, #9]
    lsr	r2, r1, #4
    lsl	r2, r2, #12
    ldrh	r3, [r4, #20]
    lsr	r1, r3, #5
    movs	r3, #3
    and	r1, r3
    lsl	r1, r1, #10
    orr	r2, r1
    ldrh	r3, [r4, #8]
    lsl	r1, r3, #20
    lsr	r1, r1, #20
    orr	r2, r1
    ldrh	r1, [r4, #16]
    lsl	r3, r1, #16
    ldrh	r4, [r4, #18]
    orr	r3, r4
    add	r1, r6, #0
    bl	AddRotatedOamEntry
.L_skip_18:
    add	r7, #1
    movs	r2, #4
    add	r8, r2
    cmp	r7, #127
    bgt	.L_skip_2
    mov	r3, r8
    ldr	r0, [r3, #0]
.L_skip_4:
    ldrh	r2, [r0, #12]
    movs	r0, #192
    lsl	r0, r0, #2
    and	r0, r2
    movs	r1, #128
    lsl	r1, r1, #2
    cmp	r0, r1
    beq	.L_skip_18
    movs	r0, #1
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_2
    b	.L_loop_5
.L_skip_2:
    add	sp, #4
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
