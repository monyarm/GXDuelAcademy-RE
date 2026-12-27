.file "refreshMonsterAttackFlags.S"
.thumb
RefreshMonsterAttackFlags:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    movs	r0, #1
    str	r0, [sp, #0]
    movs	r2, #0
    ldr	r3, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r1, r3, r0
    movs	r0, #28
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #12
    beq	.L_skip
    movs	r1, #0
    str	r1, [sp, #0]
.L_skip:
    movs	r0, #0
    mov	r8, r0
    mov	sl, r3
    ldr	r7, =ActionQueue
.L_loop_2:
    movs	r6, #0
    movs	r1, #1
    add	r1, r8
    mov	r9, r1
.L_loop:
    movs	r0, #11
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r6, r0
    ldr	r1, =TargetSelect - Duelist
    add	r1, sl
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_2
    add	r0, r4, #0
    movs	r1, #10
    str	r2, [sp, #4]
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r2, [sp, #4]
    ldr	r0, [sp, #0]
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r4, #0
    bl	CanMonsterAttack
    lsl	r0, r0, #16
    ldr	r2, [sp, #4]
    cmp	r0, #0
    beq	.L_skip_3
    cmp	r5, #0
    bne	.L_skip_2
    strh	r4, [r7, #2]
    bl	MarkMonsterCanAttack
    b	.L_skip_4
    .ltorg
.L_skip_3:
    cmp	r5, #0
    beq	.L_skip_2
    strh	r4, [r7, #2]
    bl	MarkMonsterCannotAttack
.L_skip_4:
    movs	r2, #1
.L_skip_2:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    mov	r8, r9
    mov	r1, r8
    cmp	r1, #1
    ble	.L_loop_2
    add	r0, r2, #0
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
