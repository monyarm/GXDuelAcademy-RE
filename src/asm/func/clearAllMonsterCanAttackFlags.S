.file "clearAllMonsterCanAttackFlags.S"
.thumb
ClearAllMonsterCanAttackFlags:
    push	{r4, r5, r6, r7, lr}
    movs	r1, #0
    ldr	r7, =Duelist
.L_loop_2:
    add	r6, r1, #1
    movs	r0, #11
    mul	r1, r0
    ldr	r2, =TargetSelect - Duelist
    add	r0, r7, r2
    add	r4, r1, r0
    movs	r5, #4
.L_loop:
    ldrb	r0, [r4, #0]
    cmp	r0, #255
    beq	.L_skip
    movs	r1, #10
    bl	ClearCardFlagAt
.L_skip:
    add	r4, #1
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    add	r1, r6, #0
    cmp	r1, #1
    ble	.L_loop_2
    ldr	r1, =UnkRam_020214E0
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r1, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
