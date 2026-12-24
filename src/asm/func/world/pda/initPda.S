.file "initPda.S"
.thumb
InitPda:
    push	{r4, r5, r6, lr}
    ldr	r5, =PdaScreen
    add	r0, r5, #0
    movs	r1, #36
    bl	FastClearMemory
    ldr	r6, =SaveData
    ldr	r1, =SaveData_player + SavePlayer_dorm
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    add	r2, r5, #0
    add	r2, #32
    lsr	r1, r1, #30
    movs	r0, #4
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r4, =SysState
    ldr	r0, =SysState_unk_202_0
    add	r4, r4, r0
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #29
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r5, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r5, #0]
    ldr	r0, =0xFFFFFC03
    ldrh	r1, [r5, #0]
    and	r0, r1
    movs	r1, #12
    orr	r0, r1
    strh	r0, [r5, #0]
    bl	LoadPdaScreen
    movs	r0, #2
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =WeekDay - SaveData
    add	r0, r6, r2
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #6
    beq	.L_skip_2
    cmp	r0, #0
    bne	.L_skip_3
.L_skip_2:
    movs	r0, #0
    bl	PlayMusic
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #1
    bl	PlayMusic
.L_skip_4:
    ldr	r1, =SysState
    ldr	r3, =SysState_unk_202_0
    add	r1, r1, r3
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    movs	r0, #1
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
