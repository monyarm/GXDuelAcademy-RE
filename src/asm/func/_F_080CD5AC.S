.file "_F_080CD5AC.S"
.thumb
F_080CD5AC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #132
    add	r3, r0, #0
    str	r1, [sp, #104]
    add	r7, r2, #0
    movs	r0, #0
    mov	r8, r0
    ldr	r4, =SaveData
    ldr	r1, =WeekDay - SaveData
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    add	r0, r0, r3
    movs	r1, #7
    bl	__umodsi3
    str	r0, [sp, #108]
    ldr	r5, =SaveData_player + SavePlayer_dorm
    add	r4, r4, r5
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #30
    lsr	r0, r0, #30
    str	r0, [sp, #112]
    ldr	r0, =0xFFFFDFFF
    str	r0, [sp, #116]
    ldr	r1, =0xFFFFBFFF
    str	r1, [sp, #120]
    ldr	r5, =0xFFFFF7FF
    ldr	r0, =0xFFFDFFFF
    str	r0, [sp, #124]
    ldr	r1, =0xFFEFFFFF
    mov	ip, r1
    ldr	r2, =0xFFFFFDFF
    ldr	r1, =0xFFFFFBFF
    ldr	r0, =0xFFFFEFFF
    mov	r9, r0
    ldr	r0, =0xFFFF7FFF
    str	r0, [sp, #128]
    ldr	r0, =0xFFFEFFFF
    mov	sl, r0
    ldr	r6, =0xFFFBFFFF
    ldr	r3, =0xFFF7FFFF
    ldr	r4, =0x03E0003E
    sub	r0, r7, #5
    cmp	r0, #2
    bhi	.L_skip
    ldr	r0, =0xFFDFFFFF
    and	r4, r0
    ldr	r0, =0xFFBFFFFF
    and	r4, r0
.L_skip:
    cmp	r7, #4
    bne	.L_skip_2
    and	r4, r6
    and	r4, r3
    mov	r0, ip
    and	r4, r0
    ldr	r0, =0xFFDFFFFF
    and	r4, r0
    ldr	r0, =0xFFBFFFFF
    and	r4, r0
    and	r4, r2
    and	r4, r1
    and	r4, r5
    mov	r0, r9
    and	r4, r0
    ldr	r0, [sp, #116]
    and	r4, r0
    ldr	r0, [sp, #120]
    and	r4, r0
.L_skip_2:
    sub	r0, r7, #1
    cmp	r0, #2
    bhi	.L_skip_3
    ldr	r0, =0xFFDFFFFF
    and	r4, r0
    ldr	r0, =0xFFBFFFFF
    and	r4, r0
    ldr	r0, [sp, #128]
    and	r4, r0
    mov	r0, sl
    and	r4, r0
    ldr	r0, [sp, #124]
    and	r4, r0
    and	r4, r2
    and	r4, r1
    and	r4, r5
    mov	r0, r9
    and	r4, r0
    ldr	r0, [sp, #116]
    and	r4, r0
    ldr	r0, [sp, #120]
    and	r4, r0
.L_skip_3:
    sub	r0, r7, #6
    cmp	r0, #1
    bhi	.L_skip_4
    and	r4, r2
    and	r4, r1
    and	r4, r5
.L_skip_4:
    cmp	r7, #5
    bne	.L_skip_5
    and	r4, r2
    and	r4, r1
    and	r4, r5
.L_skip_5:
    ldr	r1, [sp, #104]
    cmp	r1, #0
    bne	.L_skip_6
    ldr	r5, [sp, #108]
    cmp	r5, #6
    beq	.L_skip_7
    cmp	r5, #0
    bne	.L_skip_6
.L_skip_7:
    movs	r0, #62
    and	r4, r0
.L_skip_6:
    ldr	r0, [sp, #112]
    cmp	r0, #1
    bhi	.L_skip_8
    ldr	r0, =0xFFFFFBFF
    and	r4, r0
    ldr	r0, =0xFFFFF7FF
    and	r4, r0
.L_skip_8:
    movs	r2, #1
    ldr	r0, =SaveData
    add	r3, r0, #4
    ldr	r5, =0x00004E9C
    movs	r6, #1
.L_loop:
    add	r0, r3, r5
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #31
    cmp	r0, #0
    beq	.L_skip_9
    lsl	r0, r1, #30
    cmp	r0, #0
    blt	.L_skip_9
    add	r0, r6, #0
    lsl	r0, r2
    mov	r1, r8
    orr	r1, r0
    mov	r8, r1
.L_skip_9:
    add	r3, #4
    add	r2, #1
    cmp	r2, #25
    bls	.L_loop
    mov	r5, r8
    and	r5, r4
    mov	r8, r5
    cmp	r5, #0
    bne	.L_skip_10
    movs	r0, #0
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r4, #0
    movs	r2, #1
    movs	r3, #1
    mov	r1, sp
.L_loop_2:
    add	r0, r3, #0
    lsl	r0, r2
    mov	r5, r8
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_12
    stmia	r1!, {r2}
    add	r4, #1
.L_skip_12:
    add	r2, #1
    cmp	r2, #25
    bls	.L_loop_2
    bl	Random
    add	r1, r4, #0
    bl	Mod
    lsl	r0, r0, #2
    add	r0, sp
    ldr	r0, [r0, #0]
.L_skip_11:
    add	sp, #132
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
