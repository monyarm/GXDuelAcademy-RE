.file "_F_080E67A4.S"
.thumb
F_080E67A4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    movs	r6, #0
    ldr	r4, =BaseMemoryAddr
    ldr	r0, =WeekDay - BaseMemoryAddr
    add	r7, r4, r0
    ldr	r0, [r7, #0]
    movs	r1, #7
    bl	__umodsi3
    add	r1, r0, #0
    sub	r0, r1, #1
    cmp	r0, #3
    bls	.L_skip
    cmp	r1, #5
    beq	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    ldr	r1, =UnkRam_0200384D - BaseMemoryAddr
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #30
    cmp	r0, #1
    bhi	.L_skip_3
.L_skip:
    movs	r2, #0
    mov	r8, r2
    bl	F_080E65F0
    add	r5, r0, #0
    ldr	r0, [r7, #0]
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #1
    bne	.L_skip_4
    ldr	r3, =UnkRam_0200384D - BaseMemoryAddr
    add	r1, r4, r3
    movs	r0, #48
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    movs	r0, #2
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_4
    bl	F_080E6564
    cmp	r0, #0
    beq	.L_skip_4
    add	r5, r0, #0
.L_skip_4:
    cmp	r5, #0
    beq	.L_skip_5
    ldr	r7, =BaseMemoryAddr
    lsl	r0, r5, #3
    add	r5, r0, r7
    ldr	r1, =0x00004F04
    add	r0, r5, r1
    ldrh	r4, [r0, #0]
    ldr	r2, =WeekDay - BaseMemoryAddr
    add	r0, r7, r2
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	__umodsi3
    add	r1, r0, #0
    sub	r0, #64
    add	r4, r4, r0
    sub	r0, r4, #1
    cmp	r0, #3
    bls	.L_skip_6
    cmp	r4, #5
    bne	.L_skip_5
    ldr	r3, =0x00004F06
    add	r0, r5, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    cmp	r0, #2
    bhi	.L_skip_5
.L_skip_6:
    sub	r6, r4, r1
    ldr	r1, =0x00004F06
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    ldr	r3, =UnkRam_0200384D - BaseMemoryAddr
    add	r2, r7, r3
    lsr	r1, r1, #26
    movs	r0, #49
    neg	r0, r0
    ldrb	r7, [r2, #0]
    and	r0, r7
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #1
    mov	r8, r0
.L_skip_5:
    mov	r1, r8
    cmp	r1, #0
    bne	.L_skip_7
    ldr	r4, =BaseMemoryAddr
    ldr	r2, =WeekDay - BaseMemoryAddr
    add	r0, r4, r2
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	__umodsi3
    movs	r1, #5
    sub	r6, r1, r0
    ldr	r3, =UnkRam_0200384D - BaseMemoryAddr
    add	r2, r4, r3
    movs	r0, #49
    neg	r0, r0
    ldrb	r7, [r2, #0]
    and	r0, r7
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =0x0000384C
    add	r4, r4, r0
    ldr	r0, =0xFFFFF000
    ldrh	r1, [r4, #0]
    and	r0, r1
    strh	r0, [r4, #0]
    movs	r0, #2
    bl	F_080E6A4C
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r2, =0x00003844
    add	r0, r4, r2
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	__umodsi3
    add	r1, r0, #0
    sub	r0, r1, #5
    cmp	r0, #1
    bls	.L_skip_8
    cmp	r1, #0
    bne	.L_skip_9
.L_skip_8:
    ldr	r3, =0x0000384D
    add	r1, r4, r3
    movs	r0, #48
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #32
    bne	.L_skip_9
    movs	r0, #2
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #2
    bl	F_080E6A4C
    movs	r6, #0
    b	.L_skip_10
    .ltorg
.L_skip_9:
    ldr	r0, =BaseMemoryAddr
    ldr	r7, =UnkRam_0200384D - BaseMemoryAddr
    add	r3, r0, r7
    ldrb	r2, [r3, #0]
    lsl	r0, r2, #26
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #3
    and	r0, r1
    lsl	r0, r0, #4
    movs	r4, #49
    neg	r4, r4
    add	r1, r4, #0
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #0]
    movs	r0, #48
    and	r0, r1
    cmp	r0, #48
    bne	.L_skip_7
    movs	r6, #1
    and	r1, r4
    strb	r1, [r3, #0]
.L_skip_7:
    cmp	r6, #0
    beq	.L_skip_10
    ldr	r2, =UnkRam_02004F0C
    ldr	r0, =0x00000BF8
    add	r1, r2, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r4, #1
    add	r3, r1, #0
    movs	r1, #125
    neg	r1, r1
    mov	r8, r1
    ldr	r7, =0xFFFFF07F
    mov	ip, r7
    movs	r5, #113
    neg	r5, r5
.L_loop:
    ldrh	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip_11
    cmp	r0, r6
    bls	.L_skip_12
    sub	r0, r0, r6
    strh	r0, [r2, #0]
    ldrh	r0, [r3, #0]
    add	r0, #1
    strh	r0, [r3, #0]
    b	.L_skip_11
    .ltorg
.L_skip_12:
    movs	r0, #0
    strh	r0, [r2, #0]
    movs	r0, #3
    ldrb	r1, [r2, #2]
    orr	r0, r1
    mov	r7, r8
    and	r0, r7
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r2, #2]
    mov	r0, ip
    ldrh	r1, [r2, #2]
    and	r0, r1
    movs	r7, #208
    lsl	r7, r7, #4
    add	r1, r7, #0
    orr	r0, r1
    strh	r0, [r2, #2]
    add	r0, r5, #0
    ldrb	r1, [r2, #3]
    and	r0, r1
    strb	r0, [r2, #3]
.L_skip_11:
    add	r4, #1
    add	r2, #8
    ldr	r0, =0x0000017F
    cmp	r4, r0
    bls	.L_loop
    bl	F_080E64BC
    movs	r4, #0
    ldr	r0, =BaseMemoryAddr
    ldr	r2, =0x000060E4
    add	r5, r0, r2
.L_loop_2:
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #30
    cmp	r0, #0
    bge	.L_skip_13
    add	r0, r4, #0
    add	r1, r6, #0
    bl	F_080E6C4C
.L_skip_13:
    add	r5, #4
    add	r4, #1
    cmp	r4, #39
    bls	.L_loop_2
    ldr	r4, =BaseMemoryAddr
    ldr	r7, =0x00004CE8
    add	r1, r4, r7
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_14
    movs	r0, #37
    add	r1, r6, #0
    bl	F_080E6CAC
.L_skip_14:
    movs	r0, #84
    bl	F_080E6A78
    ldr	r0, =WeekDay - BaseMemoryAddr
    add	r1, r4, r0
    ldr	r0, [r1, #0]
    add	r0, r0, r6
    str	r0, [r1, #0]
    ldr	r1, =SysState
    ldr	r2, =SysState_unk_222_0
    add	r1, r1, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
.L_skip_10:
    neg	r0, r6
    orr	r0, r6
    lsr	r0, r0, #31
    bl	F_080CD2A4
    bl	F_080E6EF8
    add	r0, r6, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
