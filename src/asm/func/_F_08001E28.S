.file "_F_08001E28.S"
.thumb
F_08001E28:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r0, =SysState
    movs	r1, #230
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r7, [r0, #0]
    cmp	r7, #0
    bne	.L_skip
    b	.L_return
.L_skip:
    add	r5, r7, #0
    add	r5, #12
    ldrh	r0, [r7, #10]
    lsr	r4, r0, #8
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r4, r4, r0
    add	r0, r4, #0
    movs	r1, #16
    bl	Div
    mov	sl, r0
    add	r0, r4, #0
    movs	r1, #16
    bl	Mod
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    ldrb	r2, [r7, #10]
    orr	r0, r2
    strh	r0, [r7, #10]
    movs	r6, #0
    b	.L_skip_2
    .ltorg
.L_loop_2:
    add	r0, r5, #0
    add	r0, #170
    ldrb	r1, [r0, #0]
    movs	r0, #2
    and	r0, r1
    movs	r2, #172
    add	r2, r2, r5
    mov	r9, r2
    add	r2, r6, #1
    mov	r8, r2
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldrh	r0, [r5, #10]
    cmp	r0, #0
    bne	.L_skip_5
    add	r1, r5, #0
    add	r1, #54
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    add	r0, r5, #0
    add	r0, #36
    movs	r1, #1
    movs	r2, #0
    bl	ObjAnimeSetAnim
    bl	F_08001D7C
    strh	r0, [r5, #10]
    b	.L_skip_4
.L_skip_5:
    ldrh	r1, [r5, #12]
    cmp	r1, #1
    bne	.L_skip_4
    sub	r0, #1
    strh	r0, [r5, #10]
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_4
    add	r0, r5, #0
    add	r0, #36
    movs	r1, #2
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_4:
    movs	r4, #0
    movs	r2, #172
    add	r2, r2, r5
    mov	r9, r2
    add	r6, #1
    mov	r8, r6
    cmp	r4, sl
    bcs	.L_skip_6
.L_loop:
    add	r0, r5, #0
    add	r0, #36
    bl	ObjAnimeUpdate
    add	r0, r5, #0
    add	r0, #56
    bl	ObjAnimeUpdate
    add	r4, #1
    cmp	r4, sl
    bcc	.L_loop
.L_skip_6:
    movs	r0, #1
    ldrh	r1, [r7, #6]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    add	r0, r5, #0
    add	r0, #56
    ldrh	r2, [r5, #8]
    lsl	r1, r2, #16
    ldrh	r2, [r5, #6]
    orr	r1, r2
    add	r4, r5, #0
    add	r4, #168
    ldrb	r3, [r4, #0]
    movs	r2, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    add	r0, #36
    ldrh	r2, [r5, #8]
    lsl	r1, r2, #16
    ldrh	r2, [r5, #6]
    orr	r1, r2
    ldrb	r3, [r4, #0]
    movs	r2, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    add	r0, #16
    ldrh	r2, [r5, #8]
    lsl	r1, r2, #16
    ldrh	r5, [r5, #6]
    orr	r1, r5
    ldrb	r3, [r4, #0]
    movs	r2, #0
    bl	ObjAnimeDraw
.L_skip_3:
    mov	r5, r9
    mov	r6, r8
.L_skip_2:
    ldrh	r0, [r7, #4]
    cmp	r6, r0
    blt	.L_loop_2
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
