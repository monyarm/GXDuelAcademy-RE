.file "_F_080719C4.S"
.thumb
F_080719C4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #8
    add	r4, r0, #0
    add	r6, r1, #0
    movs	r7, #0
    movs	r1, #8
    bl	FastClearMemory
    ldr	r1, =0x0000FFF8
    add	r0, r1, #0
    ldrh	r2, [r4, #2]
    orr	r0, r2
    strh	r0, [r4, #2]
    movs	r0, #255
    strb	r0, [r4, #4]
    movs	r0, #7
    neg	r0, r0
    ldrb	r3, [r4, #2]
    and	r0, r3
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r4, #2]
    movs	r0, #1
    add	r1, r6, #0
    bl	F_0801F980
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    bl	CountMonsters
    cmp	r0, #0
    bne	.L_skip_2
.L_skip:
    movs	r2, #1
    neg	r2, r2
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r3, #1
    bl	F_08071890
    movs	r7, #1
.L_skip_2:
    movs	r5, #0
    ldr	r0, =TargetSelect
    mov	r8, r0
.L_loop:
    mov	r1, r8
    add	r0, r5, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_3
    mov	r0, sp
    add	r1, r6, #0
    movs	r3, #0
    bl	F_08071890
    add	r0, r4, #0
    mov	r1, sp
    bl	F_080718B4
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    add	r1, r4, #0
    mov	r0, sp
    ldmia	r0!, {r2, r3}
    stmia	r1!, {r2, r3}
    movs	r7, #1
.L_skip_3:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    add	r0, r7, #0
    add	sp, #8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
