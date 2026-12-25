.file "drawChosenMarks.S"
.thumb
DrawChosenMarks:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r0, =CardListData
    mov	r8, r0
    ldr	r0, =CardListHalf_chosen
    add	r0, r8
    ldr	r2, [r0, #0]
    lsl	r2, r2, #12
    lsr	r0, r2, #24
    lsl	r0, r0, #1
    movs	r1, #150
    lsl	r1, r1, #5
    add	r1, r8
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    mov	r9, r0
    lsr	r2, r2, #24
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    ldr	r1, =0x000012E8
    add	r0, r0, r1
    add	r0, r8
    mov	sl, r0
    ldr	r4, =VRAM + 0x1900
    movs	r1, #160
    lsl	r1, r1, #2
    add	r0, r4, #0
    bl	FastClearMemory
    ldr	r1, =CardListScreen
    ldr	r2, =CardListData_tutorial
    add	r2, r8
    ldr	r0, [r2, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    blt	.L_skip
    movs	r5, #5
    add	r0, r1, r3
    ldrb	r1, [r0, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    lsl	r1, r1, #27
    lsr	r0, r1, #28
    cmp	r0, #5
    bcs	.L_skip_3
    add	r5, r0, #0
.L_skip_3:
    ldr	r1, =CardListParams
    movs	r0, #1
    ldrb	r6, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
.L_skip_2:
    movs	r3, #0
    cmp	r3, r5
    blt	.L_skip_4
    b	.L_return
.L_skip_4:
    ldr	r2, =CardListScreen
    ldr	r0, =CardListData
    ldr	r7, =2 * CARD_LIST_HALF_SIZE
    add	r1, r0, r7
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r6, =0x00001804
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    cmp	r0, r9
    bge	.L_return
    add	r6, r2, #0
    add	r2, r1, #0
.L_loop:
    lsl	r0, r0, #1
    add	r0, sl
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #2
    add	r0, r8
    ldr	r0, [r0, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #30
    add	r1, r4, #0
    add	r1, #64
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r7, =0x0000F2D8
    add	r0, r7, #0
    strh	r0, [r4, #0]
    add	r7, #1
    add	r0, r7, #0
    strh	r0, [r4, #2]
    add	r7, #1
    add	r0, r7, #0
    strh	r0, [r1, #0]
    add	r7, #1
    add	r0, r7, #0
    strh	r0, [r1, #2]
.L_skip_5:
    add	r4, #128
    add	r3, #1
    cmp	r3, r5
    bge	.L_return
    ldr	r0, [r2, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    add	r0, r0, r3
    cmp	r0, r9
    blt	.L_loop
    b	.L_return
    .ltorg
.L_skip:
    add	r4, #2
    movs	r3, #0
    mov	ip, r1
    movs	r6, #0
.L_loop_3:
    movs	r2, #0
    add	r5, r6, #0
.L_loop_2:
    ldr	r7, =CardListData + 0xE188
    ldr	r0, [r7, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, ip
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    add	r0, r0, r5
    add	r0, r0, r2
    add	r1, r4, #0
    add	r1, #64
    cmp	r0, r9
    bge	.L_return
    lsl	r0, r0, #1
    add	r0, sl
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #2
    add	r0, r8
    ldr	r0, [r0, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #30
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r7, =0x0000F2D8
    add	r0, r7, #0
    strh	r0, [r4, #0]
    add	r7, #1
    add	r0, r7, #0
    strh	r0, [r4, #2]
    add	r7, #1
    add	r0, r7, #0
    strh	r0, [r1, #0]
    add	r7, #1
    add	r0, r7, #0
    strh	r0, [r1, #2]
.L_skip_6:
    add	r4, #4
    add	r2, #1
    cmp	r2, #13
    ble	.L_loop_2
    add	r4, #72
    add	r6, #14
    add	r3, #1
    cmp	r3, #4
    ble	.L_loop_3
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
