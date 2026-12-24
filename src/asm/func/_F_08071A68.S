.file "_F_08071A68.S"
.thumb
F_08071A68:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #28
    mov	r8, r0
    movs	r7, #0
    movs	r5, #0
    ldr	r0, =TargetSelect + TargetSelect_field + 0xB
    mov	r9, r0
    mov	r6, sp
.L_loop:
    mov	r1, r9
    add	r0, r5, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip
    add	r0, r4, #0
    bl	CanMonsterAttack
    cmp	r0, #0
    beq	.L_skip
    stmia	r6!, {r4}
    add	r7, #1
.L_skip:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    mov	r0, r8
    movs	r1, #8
    bl	FastClearMemory
    movs	r2, #0
    mov	r9, r2
    cmp	r9, r7
    bge	.L_skip_2
    add	r4, sp, #20
    mov	r6, sp
    add	r5, r7, #0
.L_loop_2:
    ldr	r1, [r6, #0]
    add	r0, r4, #0
    bl	FindBestAttack
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    mov	r0, r8
    add	r1, r4, #0
    bl	IsBetterAttack
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    mov	r1, r8
    add	r0, r4, #0
    ldmia	r0!, {r2, r3}
    stmia	r1!, {r2, r3}
    movs	r3, #1
    mov	r9, r3
.L_skip_3:
    add	r6, #4
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop_2
.L_skip_2:
    mov	r0, r9
    add	sp, #28
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
