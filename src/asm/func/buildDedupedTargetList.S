.file "buildDedupedTargetList.S"
.thumb
BuildDedupedTargetList:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #20
    mov	r9, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r8, r0
    movs	r0, #1
    mov	r1, r8
    mov	r2, sp
    bl	BuildTargetListExec
    add	r3, r0, #0
    movs	r7, #0
    cmp	r3, #0
    ble	.L_skip
    movs	r6, #0
    movs	r5, #0
    cmp	r7, r3
    bge	.L_skip_2
.L_loop:
    mov	r0, sp
    add	r4, r0, r5
    ldrb	r0, [r4, #0]
    mov	r1, r8
    add	r2, r6, #0
    str	r3, [sp, #16]
    bl	TargetingModeFilter
    add	r1, r0, #0
    and	r0, r6
    ldr	r3, [sp, #16]
    cmp	r0, #0
    bne	.L_skip_3
    orr	r6, r1
    lsl	r0, r7, #1
    mov	r1, r9
    add	r1, #4
    add	r1, r1, r0
    ldrb	r0, [r4, #0]
    strh	r0, [r1, #0]
    add	r7, #1
.L_skip_3:
    add	r5, #1
    cmp	r5, r3
    blt	.L_loop
.L_skip_2:
    movs	r0, #15
    and	r7, r0
    lsl	r1, r7, #3
    movs	r0, #121
    neg	r0, r0
    mov	r2, r9
    ldrb	r2, [r2, #3]
    and	r0, r2
    orr	r0, r1
    mov	r3, r9
    strb	r0, [r3, #3]
    movs	r0, #1
    b	.L_skip_4
.L_skip:
    movs	r0, #0
.L_skip_4:
    add	sp, #20
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
