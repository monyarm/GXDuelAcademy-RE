.file "buildTargetListExec.S"
.thumb
BuildTargetListExec:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    str	r0, [sp, #4]
    mov	sl, r2
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    mov	r9, r1
    movs	r0, #0
    mov	r8, r0
    movs	r7, #0
    mov	r0, r9
    bl	FusionRecordIndex
    ldr	r0, [sp, #4]
    bl	CountEmptyFieldSlots
    ldr	r0, =PlayerDuelData
    movs	r1, #11
    ldr	r2, [sp, #4]
    mul	r1, r2
    ldr	r3, =TargetSelect - PlayerDuelData
    add	r0, r0, r3
    add	r5, r1, r0
    movs	r6, #4
.L_loop:
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_skip
    add	r0, r4, #0
    mov	r1, r9
    mov	r2, r8
    bl	TargetingModeFilter
    add	r1, r0, #0
    cmp	r1, #0
    ble	.L_skip
    mov	r2, sl
    add	r0, r2, r7
    strb	r4, [r0, #0]
    add	r7, #1
    mov	r3, r8
    orr	r3, r1
    mov	r8, r3
.L_skip:
    add	r5, #1
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    ldr	r5, [sp, #4]
    add	r3, r5, #0
    mul	r3, r0
    add	r2, r3, r4
    ldrb	r0, [r2, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_skip_2
    str	r3, [sp, #8]
    add	r5, r2, #0
.L_loop_2:
    ldr	r1, [sp, #8]
    add	r0, r6, r1
    ldr	r2, =PlayerDuelData
    ldr	r3, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r2, r3
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r4, #0
    mov	r1, r9
    mov	r2, r8
    bl	TargetingModeFilter
    add	r1, r0, #0
    cmp	r1, #0
    ble	.L_skip_3
    mov	r2, sl
    add	r0, r2, r7
    strb	r4, [r0, #0]
    add	r7, #1
    mov	r3, r8
    orr	r3, r1
    mov	r8, r3
.L_skip_3:
    add	r6, #1
    ldrb	r0, [r5, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r5, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop_2
.L_skip_2:
    movs	r0, #0
    str	r0, [sp, #0]
    ldr	r0, [sp, #4]
    mov	r1, r9
    mov	r2, sl
    add	r3, r7, #0
    bl	ValidateTargetList
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_4
    movs	r0, #0
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    add	r0, r7, #0
.L_skip_5:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
