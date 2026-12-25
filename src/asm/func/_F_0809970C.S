.file "_F_0809970C.S"
.thumb
F_0809970C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    ldr	r1, =DuelFieldState
    movs	r0, #64
    ldrh	r1, [r1, #4]
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    cmp	r1, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r4, =Duelist
    ldr	r2, =0x0000562C
    add	r0, r4, r2
    ldrh	r0, [r0, #0]
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r0, =0x000003E7
    cmp	r2, r0
    bls	.L_skip_3
    add	r2, r0, #0
.L_skip_3:
    ldr	r0, =0x0024000D
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    add	r1, r2, #0
    movs	r2, #3
    movs	r3, #3
    bl	F_080993B4
    ldr	r0, =DuelProgress
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    cmp	r0, #1
    bls	.L_skip_4
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r4, r3
    ldrb	r2, [r0, #0]
    lsl	r1, r2, #27
    lsr	r0, r1, #29
    cmp	r0, #5
    bhi	.L_skip_4
    lsl	r0, r0, #19
    movs	r4, #192
    lsl	r4, r4, #14
    add	r3, r0, r4
    lsr	r0, r1, #29
    lsl	r0, r0, #5
    add	r1, r0, #0
    add	r1, #94
    movs	r0, #2
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_5
    movs	r2, #200
    lsl	r2, r2, #7
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r2, #136
    lsl	r2, r2, #7
.L_skip_6:
    orr	r2, r1
    add	r0, r3, #0
    movs	r1, #128
    lsl	r1, r1, #7
    bl	AddOamEntry
.L_skip_4:
    movs	r6, #28
    movs	r4, #128
    lsl	r4, r4, #14
    movs	r5, #1
.L_loop:
    movs	r1, #128
    lsl	r1, r1, #3
    add	r0, r1, #0
    add	r2, r6, #0
    orr	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    ldr	r1, =0x00008080
    bl	AddOamEntry
    add	r6, #128
    movs	r2, #128
    lsl	r2, r2, #14
    add	r4, r4, r2
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    movs	r5, #2
    ldr	r0, =0x00200010
    movs	r4, #128
    lsl	r4, r4, #8
    ldr	r2, =0x0000041E
    add	r1, r4, #0
    bl	AddOamEntry
    ldr	r7, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r6, r7, r3
    add	r0, r5, #0
    ldrb	r1, [r6, #0]
    and	r0, r1
    ldr	r2, =0x00000432
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r2, =0x00002432
.L_skip_7:
    movs	r3, #128
    lsl	r3, r3, #6
    ldr	r0, =0x0048000B
    add	r1, r4, #0
    bl	AddFlippedOamEntry
    ldrb	r6, [r6, #0]
    and	r5, r6
    ldr	r2, =0x00002432
    cmp	r5, #0
    beq	.L_skip_8
    ldr	r2, =0x00001432
.L_skip_8:
    ldr	r0, =0x0037000B
    add	r1, r4, #0
    bl	AddOamEntry
    movs	r5, #0
    ldr	r2, =SysState
    str	r2, [sp, #8]
.L_loop_3:
    ldr	r0, =DUELIST_SIZE
    mul	r0, r5
    ldr	r3, =Duelist + Duelist_timer
    add	r0, r0, r3
    ldr	r1, [r0, #0]
    add	r0, r5, #0
    bl	IsTimeWarningOn
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r4, [sp, #8]
    movs	r0, #163
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #4
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #7
    ldr	r1, =SysState + SysState_duel_kind
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    beq	.L_skip_9
    cmp	r6, #0
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    ldr	r1, =DuelFieldState
    movs	r0, #32
    ldrh	r1, [r1, #4]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    b	.L_skip_10
.L_skip_11:
    ldr	r0, =DUELIST_SIZE
    mul	r0, r5
    ldr	r2, =Duelist + Duelist_timer
    add	r0, r0, r2
    ldr	r4, [r0, #0]
    add	r0, r4, #0
    movs	r1, #225
    lsl	r1, r1, #4
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #12]
    add	r0, r4, #0
    movs	r1, #60
    bl	__udivsi3
    ldr	r3, [sp, #12]
    lsl	r1, r3, #4
    sub	r1, r1, r3
    lsl	r1, r1, #2
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    add	r0, r4, #0
    movs	r1, #60
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    movs	r2, #1
    cmp	r6, #0
    beq	.L_skip_12
    ldr	r4, =SysState + SysState_frame_count
    ldrh	r4, [r4, #0]
    lsr	r0, r4, #2
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    movs	r2, #4
.L_skip_12:
    movs	r0, #0
    mov	sl, r0
    lsl	r6, r2, #12
    mov	r9, r0
.L_loop_2:
    mov	r1, sl
    cmp	r1, #0
    bne	.L_skip_13
    ldr	r0, =0x006C000F
    cmp	r5, #1
    bne	.L_skip_14
    ldr	r0, =0x0014000F
.L_skip_14:
    ldr	r2, [sp, #12]
    add	r2, #18
    orr	r2, r6
    lsl	r2, r2, #16
    movs	r1, #0
    lsr	r2, r2, #16
    bl	AddOamEntry
.L_skip_13:
    movs	r0, #27
    mov	r2, r9
    sub	r0, r0, r2
    cmp	r5, #1
    bne	.L_skip_15
    movs	r4, #160
    lsl	r4, r4, #13
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    movs	r4, #216
    lsl	r4, r4, #15
.L_skip_16:
    orr	r4, r0
    mov	r0, r8
    movs	r1, #10
    bl	__umodsi3
    add	r2, r0, #0
    add	r2, #18
    orr	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    movs	r1, #0
    bl	AddOamEntry
    movs	r0, #39
    mov	r3, r9
    sub	r0, r0, r3
    cmp	r5, #1
    bne	.L_skip_17
    movs	r4, #160
    lsl	r4, r4, #13
    b	.L_skip_18
.L_skip_17:
    movs	r4, #216
    lsl	r4, r4, #15
.L_skip_18:
    orr	r4, r0
    add	r0, r7, #0
    movs	r1, #10
    bl	__umodsi3
    add	r2, r0, #0
    add	r2, #18
    orr	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    movs	r1, #0
    bl	AddOamEntry
    mov	r0, r8
    movs	r1, #10
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    add	r0, r7, #0
    movs	r1, #10
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    movs	r4, #5
    add	r9, r4
    movs	r0, #1
    add	sl, r0
    mov	r1, sl
    cmp	r1, #1
    ble	.L_loop_2
    movs	r0, #208
    lsl	r0, r0, #15
    cmp	r5, #1
    bne	.L_skip_19
    movs	r0, #128
    lsl	r0, r0, #13
.L_skip_19:
    movs	r4, #129
    lsl	r4, r4, #7
    add	r1, r4, #0
    ldr	r2, =0x0000050C
    bl	AddOamEntry
    ldr	r0, =0x00680020
    cmp	r5, #1
    bne	.L_skip_20
    ldr	r0, =0x00100020
.L_skip_20:
    add	r1, r4, #0
    movs	r2, #162
    lsl	r2, r2, #3
    bl	AddOamEntry
    b	.L_skip_21
    .ltorg
.L_skip_10:
    movs	r0, #208
    lsl	r0, r0, #15
    cmp	r5, #1
    bne	.L_skip_22
    movs	r0, #128
    lsl	r0, r0, #13
.L_skip_22:
    movs	r1, #129
    lsl	r1, r1, #7
    ldr	r2, =0x0000051C
    bl	AddOamEntry
.L_skip_21:
    add	r5, #1
    cmp	r5, #1
    bgt	.L_skip_23
    b	.L_loop_3
.L_skip_23:
    movs	r5, #0
    ldr	r6, =DuelFieldState + 0x29
.L_loop_4:
    movs	r4, #224
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_skip_24
    cmp	r0, #5
    bne	.L_skip_25
.L_skip_24:
    movs	r4, #208
    lsl	r0, r5, #24
    lsr	r0, r0, #24
    bl	DrawHandCount
.L_skip_25:
    cmp	r5, #1
    bne	.L_skip_26
    movs	r0, #128
    lsl	r0, r0, #12
    b	.L_skip_27
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    movs	r0, #224
    lsl	r0, r0, #15
.L_skip_27:
    orr	r0, r4
    movs	r1, #129
    lsl	r1, r1, #7
    ldr	r2, =0x00000514
    bl	AddOamEntry
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_4
    ldr	r1, =DuelFieldState
    movs	r0, #128
    lsl	r0, r0, #6
    ldrh	r1, [r1, #4]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    bl	MoveFirstSpritesToBack
.L_skip_2:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
