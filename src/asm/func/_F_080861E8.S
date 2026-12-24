.file "_F_080861E8.S"
.thumb
F_080861E8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    movs	r0, #0
    add	r1, r7, #0
    bl	IsTimeWarningOn
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    movs	r6, #3
    bl	CheckDuelPhaseValid
    cmp	r0, #0
    bne	.L_skip
    ldr	r5, =turn_timer_x
    movs	r6, #234
    lsl	r6, r6, #15
    movs	r4, #4
.L_loop:
    add	r0, r6, #0
    ldrh	r1, [r5, #0]
    orr	r0, r1
    movs	r1, #0
    ldr	r2, =0x00003696
    bl	AddOamEntry
    add	r5, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
    b	.L_return
    .ltorg
.L_skip:
    cmp	r4, #0
    beq	.L_skip_2
    ldr	r0, =SysState
    movs	r2, #253
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #2
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    movs	r6, #4
.L_skip_2:
    movs	r1, #225
    lsl	r1, r1, #4
    add	r0, r7, #0
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r0, #3
    sub	r1, r1, r0
    lsl	r1, r1, #5
    add	r1, r1, r0
    lsl	r1, r1, #4
    sub	r1, r7, r1
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    ldr	r1, =turn_timer_x
    mov	sl, r1
    movs	r2, #234
    lsl	r2, r2, #15
    mov	r8, r2
    mov	r4, r8
    ldrh	r1, [r1, #0]
    orr	r4, r1
    lsl	r6, r6, #12
    movs	r2, #128
    lsl	r2, r2, #3
    add	r1, r2, #0
    orr	r6, r1
    movs	r1, #10
    bl	__umodsi3
    add	r2, r0, #0
    movs	r0, #163
    lsl	r0, r0, #2
    mov	r9, r0
    add	r2, r9
    orr	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    movs	r1, #0
    bl	AddOamEntry
    add	r0, r7, #0
    movs	r1, #60
    bl	__udivsi3
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r0, r4, #4
    sub	r0, r0, r4
    lsl	r0, r0, #2
    sub	r0, r7, r0
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    mov	r5, r8
    mov	r1, sl
    ldrh	r1, [r1, #2]
    orr	r5, r1
    add	r0, r4, #0
    movs	r1, #10
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #10
    bl	__umodsi3
    add	r2, r0, #0
    add	r2, r9
    orr	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r5, #0
    movs	r1, #0
    bl	AddOamEntry
    mov	r5, r8
    mov	r2, sl
    ldrh	r2, [r2, #4]
    orr	r5, r2
    add	r0, r4, #0
    movs	r1, #10
    bl	__umodsi3
    add	r2, r0, #0
    add	r2, r9
    orr	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r5, #0
    movs	r1, #0
    bl	AddOamEntry
    mov	r4, r8
    mov	r0, sl
    ldrh	r0, [r0, #6]
    orr	r4, r0
    add	r0, r7, #0
    movs	r1, #10
    bl	__udivsi3
.L_loop_2:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #10
    bl	__umodsi3
    add	r2, r0, #0
    add	r2, r9
    orr	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    movs	r1, #0
    bl	AddOamEntry
    mov	r1, sl
    ldrh	r2, [r1, #8]
    mov	r1, r8
    orr	r2, r1
    mov	r8, r2
    add	r0, r7, #0
    movs	r1, #10
    bl	__umodsi3
    add	r0, r9
    orr	r6, r0
    lsl	r6, r6, #16
    lsr	r6, r6, #16
    mov	r0, r8
    movs	r1, #0
    add	r2, r6, #0
    bl	AddOamEntry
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
