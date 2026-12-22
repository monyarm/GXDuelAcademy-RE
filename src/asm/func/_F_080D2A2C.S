.file "_F_080D2A2C.S"
.thumb
F_080D2A2C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r0, =CardListData
    mov	r8, r0
    ldr	r4, =UnkRam_0203B630
    movs	r1, #189
    lsl	r1, r1, #5
    add	r0, r4, r1
    ldrb	r7, [r0, #0]
    movs	r0, #0
    cmp	r7, #PACK_COUNT
    bne	.L_skip
    movs	r0, #1
.L_skip:
    mov	r9, r0
    ldr	r2, =CardListHalf_unk_70BC_0
    add	r2, r8
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #5
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r1, =CardListHalf_unk_70BE_0
    add	r1, r8
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r0, #150
    lsl	r0, r0, #5
    add	r0, r8
    movs	r1, #20
    bl	FastClearMemory
    movs	r5, #0
    ldr	r1, =UnkRam_0203CD64 - UnkRam_0203B630
    add	r0, r4, r1
    ldrh	r1, [r0, #0]
    cmp	r5, r1
    bge	.L_skip_2
    mov	sl, r0
.L_loop:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #26
    lsr	r0, r0, #26
    add	r6, r0, #0
    mov	r1, r9
    cmp	r1, #0
    bne	.L_skip_3
    cmp	r0, r7
    bne	.L_skip_4
.L_skip_3:
    ldr	r2, [r4, #0]
    lsl	r2, r2, #10
    lsr	r2, r2, #19
    ldrh	r0, [r4, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #29
    ldrh	r0, [r4, #2]
    lsr	r3, r0, #6
    add	r0, r6, #0
    bl	F_080D2964
.L_skip_4:
    add	r4, #4
    add	r5, #1
    mov	r1, sl
    ldrh	r1, [r1, #0]
    cmp	r5, r1
    blt	.L_loop
.L_skip_2:
    movs	r1, #9
    movs	r5, #9
    ldr	r0, =CardListHalf_unk_70A8 + 18
    add	r0, r8
.L_loop_2:
    strh	r1, [r0, #0]
    sub	r0, #2
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_2
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
