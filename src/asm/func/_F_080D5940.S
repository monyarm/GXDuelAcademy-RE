.file "_F_080D5940.S"
.thumb
F_080D5940:
    push	{r4, r5, lr}
    sub	sp, #8
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r5, r0, r1
    movs	r0, #64
    ldrh	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =ScreenWork
    ldrb	r1, [r2, #8]
    lsl	r0, r1, #28
    lsr	r1, r0, #28
    add	r1, r1, r2
    lsr	r0, r0, #28
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    add	r0, #9
    strb	r0, [r1, #0]
    ldrb	r1, [r2, #8]
    lsl	r0, r1, #28
    lsr	r4, r0, #28
    add	r4, r4, r2
    lsr	r0, r0, #28
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    movs	r1, #10
    bl	FastModulo
    strb	r0, [r4, #0]
    movs	r0, #0
    bl	F_080E6D88
.L_skip:
    movs	r0, #128
    ldrh	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =ScreenWork
    ldrb	r1, [r2, #8]
    lsl	r0, r1, #28
    lsr	r1, r0, #28
    add	r1, r1, r2
    lsr	r0, r0, #28
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    ldrb	r1, [r2, #8]
    lsl	r0, r1, #28
    lsr	r4, r0, #28
    add	r4, r4, r2
    lsr	r0, r0, #28
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    movs	r1, #10
    bl	FastModulo
    strb	r0, [r4, #0]
    movs	r0, #0
    bl	F_080E6D88
.L_skip_2:
    movs	r0, #32
    ldrh	r5, [r5, #0]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r3, =ScreenWork
    ldrb	r2, [r3, #8]
    movs	r0, #15
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_4
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    sub	r0, #1
    movs	r1, #15
    and	r0, r1
    movs	r1, #16
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #8]
    movs	r0, #0
    bl	F_080E6D88
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_3:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r4, =ScreenWork
    ldrb	r3, [r4, #8]
    lsl	r1, r3, #28
    lsr	r0, r1, #28
    cmp	r0, #6
    bhi	.L_skip_6
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    movs	r2, #16
    neg	r2, r2
    and	r2, r3
    orr	r2, r0
    strb	r2, [r4, #8]
    lsl	r3, r2, #28
    lsr	r1, r2, #4
    lsr	r0, r3, #28
    cmp	r1, r0
    bcs	.L_skip_7
    lsr	r1, r3, #24
    movs	r0, #15
    and	r2, r0
    orr	r2, r1
    strb	r2, [r4, #8]
.L_skip_7:
    movs	r0, #240
    ldrb	r1, [r4, #8]
    and	r0, r1
    cmp	r0, #112
    bne	.L_skip_8
    ldr	r0, =0xFFFFF00F
    ldrh	r1, [r4, #18]
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strh	r0, [r4, #18]
.L_skip_8:
    movs	r0, #0
    bl	F_080E6D88
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_5:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r5, #2
    add	r0, r5, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r0, =UnkRam_0202B510
    ldr	r4, =UnkRam_0202B540
    movs	r2, #176
    lsl	r2, r2, #2
    movs	r1, #6
    str	r1, [sp, #0]
    add	r1, r4, #0
    movs	r3, #15
    bl	F_0800457C
    ldr	r0, =0x000A0014
    ldr	r2, =str_stop_entering_password
    movs	r1, #0
    bl	F_080046C4
    ldr	r0, =UnkRam_0202B4F0
    movs	r2, #160
    lsl	r2, r2, #2
    movs	r1, #22
    str	r1, [sp, #0]
    str	r5, [sp, #4]
    add	r1, r4, #0
    movs	r3, #14
    bl	F_08000B14
    movs	r0, #1
    movs	r1, #120
    movs	r2, #128
    bl	F_08000C4C
    ldr	r2, =ScreenWork
    movs	r0, #65
    neg	r0, r0
    ldrb	r1, [r2, #16]
    and	r0, r1
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r2, #16]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #17]
    and	r0, r1
    strb	r0, [r2, #17]
    movs	r0, #2
    bl	F_080E6D88
.L_skip_9:
    add	sp, #8
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
