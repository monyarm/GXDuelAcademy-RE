.file "_F_0807375C.S"
.thumb
F_0807375C:
    push	{r4, r5, lr}
    sub	sp, #24
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r2, sp
    movs	r1, #1
    ldrb	r3, [r2, #0]
    orr	r1, r3
    strb	r1, [r2, #0]
    mov	r3, sp
    movs	r2, #255
    and	r2, r0
    lsl	r2, r2, #1
    ldr	r1, =0xFFFFFE01
    ldrh	r4, [r3, #0]
    and	r1, r4
    orr	r1, r2
    strh	r1, [r3, #0]
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r1, #127
    and	r1, r0
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r0, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_PREMATURE_BURIAL
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #68
    cmp	r1, r0
    beq	.L_skip
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =CARD_AUTONOMOUS_ACTION_UNIT
    cmp	r1, r0
    bne	.L_skip_3
.L_skip:
    movs	r0, #1
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r4, #0
    ldr	r5, =TargetSelect + TargetSelect_field + 0xB
.L_loop:
    add	r0, r4, r5
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    beq	.L_skip_5
    mov	r0, sp
    bl	CallCanTarget
    cmp	r0, #0
    bne	.L_skip
.L_skip_5:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    movs	r0, #0
.L_skip_4:
    add	sp, #24
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
