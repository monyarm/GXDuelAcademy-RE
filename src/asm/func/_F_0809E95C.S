.file "_F_0809E95C.S"
.thumb
F_0809E95C:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    mov	r2, sp
    ldr	r6, =RoomState
    movs	r1, #163
    lsl	r1, r1, #1
    add	r0, r6, r1
    ldrh	r0, [r0, #0]
    movs	r1, #0
    strh	r0, [r2, #0]
    mov	r0, sp
    strh	r1, [r0, #2]
    movs	r0, #5
    mov	r1, sp
    bl	F_0809E280
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip
    bl	F_0809E334
    movs	r3, #165
    lsl	r3, r3, #1
    add	r0, r6, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r5, =SysState
    ldr	r7, =SysState_unk_222_0
    add	r4, r5, r7
    movs	r0, #64
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    add	r3, #2
    add	r0, r6, r3
    movs	r3, #255
    add	r2, r3, #0
    ldrh	r0, [r0, #0]
    and	r2, r0
    lsl	r2, r2, #7
    ldr	r1, =0xFFFF807F
    add	r0, r1, #0
    ldrh	r7, [r4, #0]
    and	r0, r7
    orr	r0, r2
    strh	r0, [r4, #0]
    movs	r0, #167
    lsl	r0, r0, #1
    add	r4, r6, r0
    movs	r7, #137
    lsl	r7, r7, #2
    add	r2, r5, r7
    add	r0, r3, #0
    ldrb	r4, [r4, #0]
    and	r0, r4
    lsl	r0, r0, #7
    ldrh	r4, [r2, #0]
    and	r1, r4
    orr	r1, r0
    strh	r1, [r2, #0]
    sub	r7, #213
    add	r0, r6, r7
    ldrb	r0, [r0, #0]
    and	r3, r0
    lsl	r3, r3, #15
    ldr	r0, [r2, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    orr	r0, r3
    str	r0, [r2, #0]
    movs	r0, #249
    lsl	r0, r0, #1
    add	r2, r5, r0
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #128
    lsl	r3, r3, #1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, [pc, #40]
    ldr	r4, =0x00003844
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #5
    bne	.L_skip_4
    bl	F_080E6E10
    ldr	r0, =SysState
    movs	r7, #249
    lsl	r7, r7, #1
    add	r2, r0, r7
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #192
    lsl	r3, r3, #2
    b	.L_skip_3
    .hword 0x0000
    .hword 0x0000
    lsl	r0, r0, #8
    .ltorg
.L_skip_4:
    ldr	r0, [pc, #24]
    movs	r4, #249
    lsl	r4, r4, #1
    add	r2, r0, r4
    ldr	r0, =0xFFFFC03F
    ldrh	r7, [r2, #0]
    and	r0, r7
    movs	r3, #160
    lsl	r3, r3, #1
.L_skip_3:
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    b	.L_skip_5
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip:
    .hword 0xF7FF
    .hword 0xFC2E, 0x2000   @ stc2	0, cr2, [lr], #-0
.L_skip_5:
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
