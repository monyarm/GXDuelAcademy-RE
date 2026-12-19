.file "_F_080CD2A4.S"
.thumb
F_080CD2A4:
    push	{r4, r5, lr}
    sub	sp, #12
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	r1, sp
    bl	F_080DCA00
    ldr	r1, =SysState
    ldr	r3, =SysState_unk_222_0
    add	r2, r1, r3
    movs	r0, #33
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    movs	r0, #136
    lsl	r0, r0, #2
    add	r1, r1, r0
    ldr	r0, =0x0000FFFF
    strh	r0, [r1, #0]
    cmp	r4, #1
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    bl	F_080CE838
    cmp	r0, #1
    beq	.L_skip
    ldr	r4, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r5, r4, r1
    ldr	r0, [r5, #0]
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #1
    bls	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    movs	r0, #147
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r3, =0x00004CE8
    add	r1, r4, r3
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r0, [r5, #0]
    cmp	r0, #180
    bls	.L_skip_4
    movs	r0, #67
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_4
    movs	r0, #148
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r1, =0xFFFF0000
    ldr	r0, [sp, #4]
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    ldr	r1, =0xFF83FFFF
    and	r0, r1
    ldr	r1, =0xF07FFFFF
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #20
    orr	r0, r1
    movs	r1, #224
    lsl	r1, r1, #23
    orr	r0, r1
    str	r0, [sp, #4]
    movs	r1, #16
    neg	r1, r1
    add	r2, sp, #4
    ldr	r0, [r2, #4]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    ldr	r1, =0xFFFF000F
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #9
    orr	r0, r1
    ldr	r1, =0x0001FFFF
    and	r0, r1
    movs	r1, #242
    lsl	r1, r1, #18
    orr	r0, r1
    str	r0, [r2, #4]
    ldr	r1, =0xFFFCFFFF
    ldr	r0, [sp, #4]
    and	r0, r1
    str	r0, [sp, #4]
    add	r4, r2, #0
    b	.L_skip_5
    .ltorg
.L_loop:
    ldr	r3, [sp, #4]
    lsl	r1, r3, #14
    lsr	r1, r1, #30
    add	r1, #1
    movs	r2, #3
    and	r1, r2
    lsl	r1, r1, #16
    ldr	r0, =0xFFFCFFFF
    and	r0, r3
    orr	r0, r1
    str	r0, [sp, #4]
    lsr	r0, r0, #16
    and	r2, r0
    cmp	r2, #3
    beq	.L_skip_6
.L_skip_5:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r1, [sp, #4]
    lsl	r1, r1, #14
    lsr	r1, r1, #30
    bl	F_080E6670
    cmp	r0, #0
    bne	.L_loop
.L_skip_6:
    ldr	r1, [sp, #4]
    lsr	r1, r1, #16
    movs	r0, #3
    and	r0, r1
    cmp	r0, #3
    beq	.L_skip_4
    add	r0, r4, #0
    bl	F_080E63BC
.L_skip_4:
    movs	r0, #147
    bl	F_080E6A78
.L_skip_2:
    ldr	r4, =BaseMemoryAddr
    ldr	r3, =WeekDay - BaseMemoryAddr
    add	r0, r4, r3
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #6
    bne	.L_skip_7
    ldr	r0, =UnkRam_0200384D - BaseMemoryAddr
    add	r1, r4, r0
    movs	r0, #48
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    bl	F_080BDA90
.L_skip_7:
    ldr	r4, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #1
    bne	.L_skip_8
    ldr	r3, =UnkRam_0200384D - BaseMemoryAddr
    add	r1, r4, r3
    movs	r0, #48
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    movs	r0, #21
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_8
    bl	F_080CF798
    movs	r0, #21
    bl	F_080E6A4C
.L_skip_8:
    add	sp, #12
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
