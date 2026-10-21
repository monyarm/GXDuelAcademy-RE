.file "_F_08054610.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    add	r3, r1, #0
    ldr	r0, [r2, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #148
    lsl	r1, r1, #7
    cmp	r0, r1
    beq	.L_skip
    add	r0, r2, #0
    add	r1, r3, #0
    bl	F_08051F10
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, lr}
    add	r1, r0, #0
    ldr	r0, =EffectContext
    movs	r2, #248
    lsl	r2, r2, #3
    add	r4, r0, r2
    ldr	r2, [r4, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    ldr	r0, =str_select_fusion_monster_to_return_to_the_d
    bl	AskQuestion
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r1, [pc, #24]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r0, =0x00F000F0
    bl	F_08009094
    b	.L_skip_3
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_4:
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r4, #0]
.L_skip_3:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
