.file "_F_080AA198.S"
.thumb
F_080AA198:
    push	{r4, r5, r6, r7, lr}
    ldr	r5, =ScreenWork
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #21
    lsr	r1, r0, #28
    add	r4, r5, #0
    add	r4, #64
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r4, #18]
    and	r0, r2
    strb	r0, [r4, #18]
    add	r1, #6
    add	r0, r4, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    ldr	r1, =0x00480008
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #3
    bl	ObjAnimeDraw
    movs	r6, #1
    add	r7, r5, #0
.L_loop:
    sub	r1, r6, #1
    movs	r0, #15
    and	r1, r0
    movs	r2, #16
    neg	r2, r2
    add	r0, r2, #0
    ldrb	r2, [r4, #18]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #18]
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #21
    lsr	r0, r0, #28
    add	r1, r6, #0
    sub	r1, #16
    sub	r0, r0, r1
    add	r1, r0, #0
    cmp	r0, #0
    bge	.L_skip
    add	r1, #15
.L_skip:
    asr	r1, r1, #4
    lsl	r1, r1, #4
    sub	r1, r0, r1
    lsl	r1, r1, #16
    movs	r2, #192
    lsl	r2, r2, #11
    add	r1, r1, r2
    lsr	r1, r1, #16
    add	r0, r4, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    movs	r1, #4
    sub	r1, r1, r6
    lsl	r1, r1, #20
    movs	r5, #8
    orr	r1, r5
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #3
    bl	ObjAnimeDraw
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #21
    lsr	r0, r0, #28
    add	r0, r0, r6
    add	r1, r0, #0
    cmp	r0, #0
    bge	.L_skip_2
    add	r1, #15
.L_skip_2:
    asr	r1, r1, #4
    lsl	r1, r1, #4
    sub	r1, r0, r1
    lsl	r1, r1, #16
    movs	r2, #192
    lsl	r2, r2, #11
    add	r1, r1, r2
    lsr	r1, r1, #16
    add	r0, r4, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    add	r1, r6, #5
    lsl	r1, r1, #20
    orr	r1, r5
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #3
    bl	ObjAnimeDraw
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
