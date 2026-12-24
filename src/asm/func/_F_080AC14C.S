.file "_F_080AC14C.S"
.thumb
F_080AC14C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    ldr	r1, =CardListData
    ldr	r0, =0x0000E189
    add	r1, r1, r0
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #8
    beq	.L_skip
    b	.L_return
.L_skip:
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_2
    movs	r4, #0
    movs	r2, #9
    mov	r9, r2
    ldr	r0, =CardListScreen
    movs	r1, #128
    lsl	r1, r1, #5
    add	r1, r1, r0
    mov	ip, r1
    ldr	r7, =0x00000C04
    movs	r6, #0
    movs	r5, #0
.L_loop_2:
    movs	r2, #0
    mov	r0, r9
    sub	r3, r0, r4
    mov	r0, ip
    add	r1, r5, r0
.L_loop:
    cmp	r2, r3
    bne	.L_skip_3
    strh	r7, [r1, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r2, r3
    bge	.L_skip_5
    strh	r6, [r1, #0]
    b	.L_skip_4
.L_skip_5:
    movs	r0, #2
    strh	r0, [r1, #0]
.L_skip_4:
    add	r1, #2
    add	r2, #1
    cmp	r2, #29
    ble	.L_loop
    add	r5, #64
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop_2
    cmp	r4, #3
    bgt	.L_skip_2
    ldr	r1, =CardListScreen
    movs	r3, #2
    lsl	r0, r4, #6
    movs	r2, #128
    lsl	r2, r2, #5
    add	r0, r0, r2
    add	r1, r0, r1
.L_loop_4:
    movs	r2, #29
    add	r0, r1, #0
    add	r0, #58
.L_loop_3:
    strh	r3, [r0, #0]
    sub	r0, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop_3
    add	r1, #64
    add	r4, #1
    cmp	r4, #3
    ble	.L_loop_4
.L_skip_2:
    movs	r4, #4
    ldr	r7, =CardListScreen
    movs	r0, #128
    lsl	r0, r0, #5
    add	r6, r7, r0
    add	r5, r6, #0
.L_loop_7:
    sub	r1, r4, #4
    lsr	r0, r1, #31
    add	r1, r1, r0
    asr	r1, r1, #1
    ldr	r2, =CardListScreen_related_shown
    add	r0, r7, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    cmp	r1, r0
    bne	.L_skip_6
    lsl	r0, r4, #6
    add	r0, r0, r6
    movs	r1, #20
    bl	FastClearMemory
    add	r3, r4, #1
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    add	r3, r4, #1
    movs	r1, #2
    movs	r2, #9
    lsl	r0, r4, #6
    add	r0, r0, r5
    add	r0, #18
.L_loop_5:
    strh	r1, [r0, #0]
    sub	r0, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop_5
.L_skip_7:
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip_8
    movs	r1, #2
    lsl	r0, r4, #6
    add	r0, r0, r5
    add	r0, #20
    movs	r2, #19
.L_loop_6:
    strh	r1, [r0, #0]
    add	r0, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop_6
.L_skip_8:
    add	r4, r3, #0
    cmp	r4, #19
    ble	.L_loop_7
    ldr	r0, =SysState
    movs	r2, #242
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =CopyCardListMaps+1
    str	r0, [r1, #0]
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
