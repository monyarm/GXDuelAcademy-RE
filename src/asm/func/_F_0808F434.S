.file "_F_0808F434.S"
.thumb
F_0808F434:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    add	r4, r2, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    lsl	r1, r1, #16
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #1
    add	r3, r2, #0
    add	r3, #8
    add	r3, r4, r3
    add	r0, r2, #0
    add	r0, #16
    add	r0, r4, r0
    str	r0, [sp, #0]
    lsr	r1, r1, #11
    ldr	r7, =OBJ_VRAM
    add	r7, r7, r1
    mov	sl, r7
    ldrh	r3, [r3, #0]
    lsl	r0, r3, #5
    ldr	r1, [sp, #0]
    add	r0, r1, r0
    str	r0, [sp, #4]
    add	r0, #8
    mov	r9, r0
    mov	r3, r8
    lsl	r0, r3, #1
    ldr	r7, =OBJ_PLTT
    add	r0, r0, r7
    add	r4, #8
    add	r1, r4, #0
    bl	LoadDataInWordChuncks
    movs	r7, #0
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_5:
    mov	r1, r9
    ldrh	r0, [r1, #0]
    movs	r2, #2
    add	r9, r2
    mov	r3, r9
    ldrh	r1, [r3, #0]
    add	r9, r2
    movs	r6, #63
    and	r6, r0
    lsr	r2, r0, #8
    ldr	r0, =0x000003FF
    and	r0, r1
    lsl	r0, r0, #5
    ldr	r3, [sp, #0]
    add	r5, r3, r0
    movs	r0, #192
    lsl	r0, r0, #4
    and	r1, r0
    lsr	r1, r1, #10
    add	r3, r1, #0
    lsl	r6, r6, #6
    lsl	r0, r2, #26
    lsr	r2, r0, #16
    cmp	r1, #1
    beq	.L_skip_2
    cmp	r1, #1
    bgt	.L_skip_3
    cmp	r1, #0
    beq	.L_skip_4
    add	r6, r7, #1
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r3, #2
    beq	.L_skip_6
    cmp	r3, #3
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    add	r6, r7, #1
    b	.L_skip_5
.L_skip_4:
    mov	r1, sl
    add	r0, r1, r6
    add	r6, r7, #1
    add	r3, r0, r2
    movs	r4, #31
.L_loop:
    movs	r1, #0
    ldrb	r0, [r5, #0]
    add	r2, r0, #0
    movs	r7, #240
    and	r0, r7
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_9
    lsr	r0, r0, #28
    add	r0, r8
    lsl	r0, r0, #24
    lsr	r1, r0, #16
.L_skip_9:
    movs	r0, #15
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_10
    add	r0, r8
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r1, r0, #16
.L_skip_10:
    strh	r1, [r3, #0]
    add	r5, #1
    add	r3, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
    b	.L_skip_5
.L_skip_2:
    movs	r0, #6
    mov	ip, r0
    movs	r4, #0
    mov	r1, sl
    add	r0, r1, r6
    add	r6, r7, #1
    add	r7, r0, r2
.L_loop_2:
    movs	r3, #0
    ldrb	r0, [r5, #0]
    add	r1, r0, #0
    movs	r2, #240
    and	r0, r2
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_11
    lsr	r0, r0, #28
    add	r0, r8
    lsl	r0, r0, #24
    lsr	r3, r0, #16
.L_skip_11:
    movs	r0, #15
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    add	r0, r8
    orr	r3, r0
    lsl	r0, r3, #16
    lsr	r3, r0, #16
.L_skip_12:
    mov	r0, ip
    add	r2, r7, r0
    lsl	r0, r4, #1
    sub	r2, r2, r0
    lsr	r1, r3, #8
    lsl	r0, r3, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #0]
    add	r5, #1
    add	r0, r4, #0
    cmp	r4, #0
    bge	.L_skip_13
    add	r0, r4, #3
.L_skip_13:
    asr	r0, r0, #2
    lsl	r0, r0, #2
    sub	r0, r4, r0
    cmp	r0, #3
    bne	.L_skip_14
    movs	r1, #16
    add	ip, r1
.L_skip_14:
    add	r4, #1
    cmp	r4, #31
    ble	.L_loop_2
    b	.L_skip_5
.L_skip_6:
    movs	r3, #56
    mov	ip, r3
    movs	r4, #0
    mov	r1, sl
    add	r0, r1, r6
    add	r6, r7, #1
    add	r2, r0, r2
.L_loop_3:
    movs	r3, #0
    ldrb	r0, [r5, #0]
    add	r1, r0, #0
    movs	r7, #240
    and	r0, r7
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_15
    lsr	r0, r0, #28
    add	r0, r8
    lsl	r0, r0, #24
    lsr	r3, r0, #16
.L_skip_15:
    movs	r0, #15
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_16
    add	r0, r8
    orr	r3, r0
    lsl	r0, r3, #16
    lsr	r3, r0, #16
.L_skip_16:
    lsl	r0, r4, #1
    mov	r7, ip
    add	r1, r2, r7
    add	r0, r0, r1
    strh	r3, [r0, #0]
    add	r5, #1
    add	r0, r4, #0
    cmp	r4, #0
    bge	.L_skip_17
    add	r0, r4, #3
.L_skip_17:
    asr	r0, r0, #2
    lsl	r0, r0, #2
    sub	r0, r4, r0
    cmp	r0, #3
    bne	.L_skip_18
    movs	r0, #16
    neg	r0, r0
    add	ip, r0
.L_skip_18:
    add	r4, #1
    cmp	r4, #31
    ble	.L_loop_3
    b	.L_skip_5
.L_skip_8:
    movs	r4, #31
    mov	r1, sl
    add	r0, r1, r6
    add	r6, r7, #1
    add	r0, r0, r2
    add	r2, r0, #0
    add	r2, #62
.L_loop_4:
    movs	r3, #0
    ldrb	r0, [r5, #0]
    add	r1, r0, #0
    movs	r7, #240
    and	r0, r7
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_19
    lsr	r0, r0, #28
    add	r0, r8
    lsl	r0, r0, #24
    lsr	r3, r0, #16
.L_skip_19:
    movs	r0, #15
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_20
    add	r0, r8
    orr	r3, r0
    lsl	r0, r3, #16
    lsr	r3, r0, #16
.L_skip_20:
    lsr	r1, r3, #8
    lsl	r0, r3, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #0]
    add	r5, #1
    sub	r2, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_4
.L_skip_5:
    add	r7, r6, #0
.L_skip:
    ldr	r0, [sp, #4]
    ldrh	r0, [r0, #0]
    cmp	r7, r0
    bge	.L_skip_21
    b	.L_loop_5
.L_skip_21:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
