.file "drawTextBoxSprites.S"
.thumb
DrawTextBoxSprites:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    str	r0, [sp, #0]
    ldr	r2, =SysState
    movs	r3, #232
    lsl	r3, r3, #1
    add	r0, r2, r3
    ldr	r7, [r0, #0]
    cmp	r7, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r4, #222
    lsl	r4, r4, #1
    add	r0, r2, r4
    ldr	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    movs	r0, #3
    mov	r8, r0
    ldrh	r2, [r7, #16]
    mov	r9, r2
    ldrh	r3, [r7, #38]
    lsl	r0, r3, #16
    asr	r0, r0, #24
    add	r0, r1, r0
    lsl	r1, r2, #2
    sub	r0, r0, r1
    str	r0, [sp, #8]
    cmp	r2, #0
    bgt	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    movs	r0, #1
    mov	r4, r8
    lsl	r0, r4
    ldrh	r3, [r7, #38]
    ldrh	r1, [r7, #14]
    cmp	r9, r0
    bge	.L_skip_5
    movs	r2, #1
.L_loop:
    movs	r0, #1
    neg	r0, r0
    add	r8, r0
    add	r0, r2, #0
    mov	r4, r8
    lsl	r0, r4
    cmp	r9, r0
    blt	.L_loop
.L_skip_5:
    movs	r6, #3
    add	r5, r1, #0
    lsl	r0, r3, #24
    asr	r0, r0, #24
    ldr	r1, [sp, #0]
    add	r0, r1, r0
    lsl	r1, r5, #2
    sub	r0, r0, r1
    str	r0, [sp, #4]
    cmp	r5, #0
    ble	.L_skip_6
    mov	r2, r8
    lsl	r2, r2, #2
    mov	sl, r2
.L_loop_4:
    movs	r0, #1
    lsl	r0, r6
    cmp	r5, r0
    bge	.L_skip_7
    movs	r1, #1
.L_loop_2:
    sub	r6, #1
    add	r0, r1, #0
    lsl	r0, r6
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_7:
    ldr	r4, =table_17D5F40
    ldr	r3, =0x0000FFFF
    mov	r0, r8
    lsl	r2, r0, #2
.L_loop_3:
    add	r0, r2, r6
    lsl	r0, r0, #1
    add	r0, r0, r4
    add	r1, r2, #0
    ldrh	r0, [r0, #0]
    cmp	r0, r3
    bne	.L_skip_8
    cmp	r6, #1
    ble	.L_skip_9
    sub	r6, #1
    b	.L_loop_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    mov	r2, r8
    cmp	r2, #1
    ble	.L_skip_8
    sub	r2, r1, #4
    movs	r0, #4
    neg	r0, r0
    add	sl, r0
    movs	r1, #1
    neg	r1, r1
    add	r8, r1
    b	.L_loop_3
.L_skip_8:
    mov	r2, r8
    lsl	r0, r2, #3
    ldr	r3, [sp, #8]
    add	r0, r3, r0
    cmp	r0, #0
    blt	.L_skip_10
    cmp	r3, #159
    bgt	.L_skip_10
    ldr	r4, [sp, #4]
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    lsl	r1, r3, #16
    orr	r0, r1
    mov	r2, sl
    add	r1, r2, r6
    lsl	r1, r1, #1
    ldr	r3, =table_17D5F40
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    ldrh	r4, [r7, #4]
    lsl	r2, r4, #12
    ldrh	r4, [r7, #0]
    lsl	r3, r4, #10
    orr	r2, r3
    ldrh	r3, [r7, #2]
    lsl	r4, r3, #18
    lsr	r4, r4, #18
    mov	ip, r4
    mov	r3, r9
    ldrh	r4, [r7, #16]
    sub	r3, r4, r3
    lsl	r3, r3, #5
    add	ip, r3
    ldrh	r4, [r7, #14]
    add	r4, ip
    sub	r4, r4, r5
    orr	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    bl	AddOamEntry
.L_skip_10:
    movs	r0, #1
    lsl	r0, r6
    sub	r5, r5, r0
    lsl	r0, r0, #3
    ldr	r4, [sp, #4]
    add	r4, r4, r0
    str	r4, [sp, #4]
    cmp	r5, #0
    bgt	.L_loop_4
.L_skip_6:
    movs	r0, #1
    mov	r1, r8
    lsl	r0, r1
    mov	r2, r9
    sub	r2, r2, r0
    mov	r9, r2
    lsl	r0, r0, #3
    ldr	r3, [sp, #8]
    add	r3, r3, r0
    str	r3, [sp, #8]
    cmp	r2, #0
    ble	.L_skip_2
    b	.L_skip_4
.L_skip_2:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
