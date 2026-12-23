.file "_F_08008624.S"
.thumb
F_08008624:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r2, =DuelState
    ldr	r0, =DuelState_unk_63C_0
    add	r1, r2, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r4, #0
    mov	ip, r2
    ldr	r2, =DuelState_unk_63E
    add	r2, ip
    movs	r3, #255
.L_loop:
    add	r1, r4, r2
    ldrb	r0, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    add	r4, #1
    cmp	r4, #14
    ble	.L_loop
    movs	r6, #0
    movs	r1, #255
    mov	sl, r1
    movs	r4, #0
    ldr	r5, =Duelist
    ldr	r7, =TargetSelect - Duelist + TargetSelect_field + 0xB
    add	r7, r7, r5
    mov	r9, r7
    movs	r0, #40
    add	r0, r0, r5
    mov	r8, r0
.L_loop_2:
    mov	r1, r9
    add	r0, r4, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip
    movs	r3, #127
    and	r3, r2
    add	r0, r3, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    lsr	r3, r2, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r0, r1, r5
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    mov	r7, r8
    add	r0, r1, r7
    ldr	r0, [r0, #0]
    cmp	r0, r6
    bls	.L_skip
    cmp	r3, #1
    bne	.L_skip
    add	r6, r0, #0
    mov	sl, r2
.L_skip:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_2
    ldr	r0, =0x00000E3E
    add	r0, ip
    mov	r1, sl
    strb	r1, [r0, #0]
    ldr	r0, =0x00000646
    add	r0, ip
    strb	r1, [r0, #0]
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
