.file "drawSimpleBattle.S"
.thumb
DrawSimpleBattle:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r8, r1
    movs	r7, #0
.L_loop:
    movs	r0, #78
    mul	r0, r7
    add	r5, r0, #0
    add	r5, #61
    movs	r0, #36
    mov	r9, r0
    lsl	r1, r7, #3
    mov	r6, r8
    asr	r6, r1
    movs	r0, #1
    and	r6, r0
    add	r4, r1, #0
    mov	r1, sl
    cmp	r1, #4
    bhi	.L_case
    lsl	r0, r1, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
.L_case_2:
    movs	r0, #8
    lsl	r0, r4
    mov	r3, r8
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =BattleState
    movs	r0, #1
    sub	r0, r0, r7
    lsl	r0, r0, #2
    add	r1, #68
    add	r0, r0, r1
    lsl	r2, r7, #2
    add	r2, r2, r1
    ldr	r1, [r0, #0]
    ldr	r0, [r2, #0]
    sub	r1, r1, r0
    add	r0, r7, #0
    movs	r2, #1
    bl	DrawDamage
.L_skip:
    movs	r0, #12
    lsl	r0, r4
    mov	r1, r8
    and	r0, r1
    cmp	r0, #0
    beq	.L_case
    movs	r0, #78
    add	r5, r7, #0
    mul	r5, r0
    ldr	r4, =table_17D6F60
    ldr	r0, =SysState
    movs	r3, #253
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    movs	r1, #10
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, r0, r4
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #24
    asr	r1, r1, #24
    add	r1, #61
    add	r5, r5, r1
    add	r4, #10
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #24
    asr	r0, r0, #24
    add	r0, #36
    mov	r9, r0
    b	.L_case
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    movs	r0, #8
    lsl	r0, r4
    mov	r1, r8
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =BattleState
    movs	r0, #1
    sub	r0, r0, r7
    lsl	r0, r0, #2
    add	r1, #68
    add	r0, r0, r1
    lsl	r2, r7, #2
    add	r2, r2, r1
    ldr	r1, [r0, #0]
    ldr	r0, [r2, #0]
    sub	r1, r1, r0
    add	r0, r7, #0
    movs	r2, #0
    bl	DrawDamage
.L_skip_2:
    movs	r0, #4
    lsl	r0, r4
    mov	r3, r8
    and	r0, r3
    cmp	r0, #0
    beq	.L_case
    b	.L_skip_3
    .ltorg
.L_case_4:
    movs	r0, #4
    lsl	r0, r4
    mov	r1, r8
    and	r0, r1
    cmp	r0, #0
    beq	.L_case
    movs	r6, #0
.L_case:
    cmp	r6, #0
    beq	.L_skip_3
    mov	r3, r9
    lsl	r0, r3, #16
    orr	r0, r5
    movs	r1, #1
    add	r2, r7, #0
    and	r2, r1
    add	r2, #10
    lsl	r2, r2, #12
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #192
    bl	AddOamEntry
    add	r5, #4
    mov	r0, r9
    add	r0, #12
    lsl	r0, r0, #16
    orr	r5, r0
    movs	r0, #1
    and	r0, r7
    lsl	r0, r0, #1
    add	r0, #12
    lsl	r1, r0, #12
    cmp	r7, #0
    beq	.L_skip_4
    movs	r0, #162
    lsl	r0, r0, #1
    b	.L_skip_5
.L_skip_4:
    movs	r0, #130
    lsl	r0, r0, #1
.L_skip_5:
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r2, r0, #16
    add	r0, r5, #0
    movs	r1, #128
    bl	AddOamEntry8bpp
.L_skip_3:
    add	r7, #1
    cmp	r7, #1
    bgt	.L_return
    b	.L_loop
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
