.file "_F_080EE7D4.S"
.thumb
F_080EE7D4:
    push	{r4, r5, r6, lr}
    movs	r6, #0
    ldr	r1, =SysState
    ldr	r2, =0x000001F3
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsr	r3, r0, #6
    movs	r0, #250
    lsl	r0, r0, #1
    add	r2, r1, r0
    movs	r0, #63
    ldrb	r2, [r2, #0]
    and	r0, r2
    lsl	r0, r0, #2
    orr	r0, r3
    add	r2, r1, #0
    cmp	r0, #7
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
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
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
.L_case:
    bl	F_080ED064
    ldr	r1, =UnkRam_03002F10
    movs	r0, #60
    strh	r0, [r1, #32]
    movs	r0, #19
    bl	F_080E6D88
    ldr	r1, =SysState
    ldr	r2, =0x000001F3
    add	r2, r2, r1
    mov	ip, r2
    ldrb	r5, [r2, #0]
    lsr	r0, r5, #6
    movs	r3, #250
    lsl	r3, r3, #1
    add	r4, r1, r3
    b	.L_skip_3
    .ltorg
.L_case_2:
    ldr	r0, =UnkRam_03002F10
    ldrh	r1, [r0, #32]
    sub	r1, #1
    strh	r1, [r0, #32]
    movs	r0, #16
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_4
    movs	r0, #0
    bl	F_080ED0EC
    b	.L_skip_5
    .ltorg
.L_skip_4:
    movs	r0, #1
    bl	F_080ED0EC
.L_skip_5:
    ldr	r0, =UnkRam_03002F10
    movs	r1, #32
    ldrsh	r0, [r0, r1]
    cmp	r0, #0
    bgt	.L_skip_2
    bl	F_080ED120
    ldr	r1, =SysState
    ldr	r2, =0x000001F3
    add	r2, r2, r1
    mov	ip, r2
    ldrb	r5, [r2, #0]
    lsr	r0, r5, #6
    movs	r3, #250
    lsl	r3, r3, #1
    add	r4, r1, r3
    b	.L_skip_3
    .ltorg
.L_case_3:
    bl	F_080ED188
    cmp	r0, #1
    bne	.L_skip_2
    bl	F_080ED20C
    b	.L_skip_6
.L_case_4:
    bl	F_080ED244
    cmp	r0, #1
    bne	.L_skip_2
    ldr	r1, =UnkRam_03002F10
    movs	r0, #60
    strh	r0, [r1, #32]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r1, =UnkRam_03002F10
    ldrh	r0, [r1, #32]
    sub	r0, #1
    strh	r0, [r1, #32]
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    bl	F_080ED298
    b	.L_skip_6
    .ltorg
.L_case_6:
    bl	F_080ED2DC
    cmp	r0, #1
    bne	.L_skip_2
    b	.L_skip_6
.L_case_7:
    bl	F_080ED358
.L_skip_6:
    ldr	r1, =SysState
    ldr	r0, =0x000001F3
    add	r0, r0, r1
    mov	ip, r0
    ldrb	r5, [r0, #0]
    lsr	r0, r5, #6
    movs	r2, #250
    lsl	r2, r2, #1
    add	r4, r1, r2
.L_skip_3:
    movs	r3, #63
    add	r1, r3, #0
    ldrb	r2, [r4, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r3, #0
    and	r0, r5
    orr	r0, r2
    mov	r2, ip
    strb	r0, [r2, #0]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_skip_2
    .ltorg
.L_case_8:
    movs	r0, #249
    lsl	r0, r0, #1
    add	r2, r2, r0
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #192
    lsl	r3, r3, #1
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r6, #1
.L_skip_2:
    bl	F_080EBB70
    bl	F_080EC104
    bl	F_080EC2D4
    bl	F_080EC48C
    add	r0, r6, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
