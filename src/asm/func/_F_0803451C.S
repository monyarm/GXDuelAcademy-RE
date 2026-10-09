.file "_F_0803451C.S"
.thumb
    push	{r4, lr}
    add	r3, r0, #0
    add	r4, r1, #0
    ldr	r2, =PlayerDuelData
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r0, =0x00002B08
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r0, r3, #0
    add	r1, r4, #0
    bl	F_08032CE4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r5, r0, #0
    mov	r8, r1
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #12
    beq	.L_skip_2
    movs	r0, #1
    b	.L_return_2
.L_skip_2:
    add	r0, r5, #0
    mov	r1, r8
    bl	F_08030304
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r7, =PlayerDuelData
    ldrh	r2, [r5, #0]
    lsl	r3, r2, #23
    lsr	r1, r3, #24
    movs	r4, #127
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r0, #128
    mov	ip, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =0x00002B08
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r7
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_4
    lsr	r1, r3, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, ip
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r7
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_4
    lsr	r0, r3, #24
    movs	r1, #32
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    add	r0, r5, #0
    mov	r1, r8
    bl	EffectActivationGatekeeper
    cmp	r0, #0
    beq	.L_skip_4
    movs	r6, #0
    movs	r4, #0
    ldr	r1, =card_number_to_id
    mov	r9, r1
.L_loop:
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r4, r0
    ldr	r2, =0x00005610
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_5
    movs	r1, #127
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =0x0000147A
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_5
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    movs	r6, #1
.L_skip_5:
    add	r4, #1
    cmp	r4, #4
    bgt	.L_skip_6
    cmp	r6, #0
    beq	.L_loop
.L_skip_6:
    cmp	r6, #0
    beq	.L_skip_4
    add	r0, r5, #0
    mov	r1, r8
    bl	F_080318E4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_2
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return_2:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r0, =PlayerDuelData
    ldr	r2, =0x0000562E
    add	r1, r0, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #27
    lsr	r1, r1, #29
    add	r6, r0, #0
    cmp	r1, #2
    beq	.L_skip_7
    cmp	r1, #4
    bne	.L_skip_8
.L_skip_7:
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #5
    bne	.L_skip_8
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080317F8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #0
.L_return_3:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
