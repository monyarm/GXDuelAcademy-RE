.file "_F_0804C544.S"
.thumb
    push	{r4, r5, lr}
    add	r4, r0, #0
    movs	r5, #1
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r5, #2
.L_skip:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    bl	F_0801B28C
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r2, [r4, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip_2
    add	r0, r4, #0
    bl	EffectActivationGatekeeper
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    ble	.L_skip_2
    movs	r5, #0
    ldr	r3, =PlayerDuelData
    ldrb	r4, [r4, #0]
    lsl	r4, r4, #31
    lsr	r0, r4, #31
    ldr	r7, =0x00002B08
    add	r1, r0, #0
    mul	r1, r7
    add	r1, r1, r3
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    add	r6, r3, #0
    cmp	r5, r0
    bge	.L_skip_2
    mov	r8, r6
    add	r3, r7, #0
    ldr	r1, =card_number_to_id
    mov	ip, r1
    ldr	r2, =0x00002824
    add	r7, r6, r2
.L_loop:
    lsr	r0, r4, #31
    mul	r0, r3
    add	r0, r5, r0
    add	r0, r0, r7
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r3
    add	r0, r0, r1
    add	r0, r8
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, ip
    ldr	r1, =0x00000FF8
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_3
    lsr	r0, r4, #31
    add	r1, r2, #0
    movs	r2, #1
    movs	r3, #4
    bl	RecordMonsterSet
    movs	r0, #10
    b	.L_return
    .ltorg
.L_skip_3:
    add	r5, #1
    lsr	r0, r4, #31
    add	r1, r0, #0
    mul	r1, r3
    add	r1, r1, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    blt	.L_loop
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
