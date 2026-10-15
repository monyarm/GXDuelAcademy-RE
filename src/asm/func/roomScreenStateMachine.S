.file "roomScreenStateMachine.S"
.thumb
RoomScreenStateMachine:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r7, r0, #0
    movs	r0, #0
    mov	r8, r0
    ldr	r2, =RoomState
    movs	r3, #170
    lsl	r3, r3, #1
    add	r1, r2, r3
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    add	r5, r2, #0
    cmp	r0, #0
    bne	.L_skip
    ldr	r6, =UnkRam_0203B0C0
    ldr	r1, =UnkRam_03002EF0
    ldr	r2, =UnkRam_0203B610
    movs	r4, #0
    movs	r3, #7
    add	r0, r5, #0
    add	r0, #34
.L_loop:
    strh	r4, [r0, #0]
    sub	r0, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop
    ldr	r5, =RoomState
    movs	r4, #0
    strh	r4, [r5, #18]
    add	r0, r6, #0
    movs	r3, #10
    bl	InteractionStateAllocInit
    movs	r0, #168
    lsl	r0, r0, #1
    add	r1, r5, r0
    ldr	r0, =F_080A7D20+1
    str	r0, [r1, #0]
    ldr	r2, =0x00000544
    add	r1, r6, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    bl	F_080E2350
    strh	r4, [r5, #16]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r5, r0
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    ldr	r0, =SysState
    movs	r3, #238
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip_2
    cmp	r0, #2
    beq	.L_skip_3
    movs	r2, #0
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrh	r2, [r7, #2]
    b	.L_skip_4
.L_skip_3:
    ldrh	r2, [r7, #4]
.L_skip_4:
    ldr	r0, =RoomState
    ldrh	r1, [r0, #16]
    add	r5, r0, #0
    cmp	r1, #4
    bls	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    lsl	r0, r1, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip_6
    movs	r0, #1
    bl	RoomCleanupForMenu
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    movs	r0, #0
    strh	r0, [r5, #18]
    bl	DispatchRoomMenuHandler
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r2, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    ldr	r3, =0x0000020E
    add	r2, r2, r3
    movs	r1, #15
    ldrb	r0, [r0, #22]
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    ldrh	r0, [r5, #16]
    add	r0, #1
    strh	r0, [r5, #16]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    add	r0, r2, #0
    movs	r1, #1
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_skip_6
    ldr	r4, =RoomState
    movs	r0, #168
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #0
    str	r0, [r1, #0]
    bl	F_080E254C
    ldrh	r0, [r4, #16]
    add	r0, #1
    strh	r0, [r4, #16]
    b	.L_skip_6
    .ltorg
.L_case_4:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip_6
    movs	r1, #0
    mov	r8, r1
.L_skip_7:
    ldr	r1, =RoomState
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    b	.L_skip_6
    .ltorg
.L_case_5:
    cmp	r2, #0
    beq	.L_skip_8
    add	r0, r2, #0
    bl	F_0809FEE8
    ldr	r1, =RoomState
    str	r0, [r1, #12]
    movs	r2, #170
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #4
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
.L_skip_8:
    movs	r0, #1
    mov	r8, r0
.L_skip_6:
    mov	r0, r8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
    ldr	r3, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r2, r3, r0
    ldrb	r1, [r2, #0]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #2
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_9:
    ldr	r0, =F_080A9534+1
    str	r0, [r3, #0]
    movs	r0, #1
    bx	lr
    .ltorg
