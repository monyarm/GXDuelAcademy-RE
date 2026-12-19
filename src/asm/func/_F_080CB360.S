.file "_F_080CB360.S"
.thumb
F_080CB360:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    movs	r4, #0
    ldr	r5, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r6, r0, #28
    ldr	r0, =UnkRam_02004D28 - BaseMemoryAddr
    add	r1, r5, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r4, #1
.L_skip:
    cmp	r4, #0
    bne	.L_skip_2
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r0, r5, r1
    ldr	r0, [r0, #0]
    cmp	r0, #91
    bls	.L_skip_3
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #6
    bne	.L_skip_3
    ldr	r0, =UnkRam_0200384D - BaseMemoryAddr
    add	r1, r5, r0
    movs	r0, #48
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #32
    bne	.L_skip_3
    cmp	r7, #12
    bne	.L_skip_3
    movs	r0, #13
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r4, =0x0000023D
.L_skip_3:
    cmp	r4, #0
    bne	.L_skip_2
    movs	r4, #90
    cmp	r6, #2
    bls	.L_skip_2
    movs	r4, #102
    cmp	r6, #10
    bhi	.L_skip_2
    movs	r4, #96
.L_skip_2:
    add	r0, r4, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
