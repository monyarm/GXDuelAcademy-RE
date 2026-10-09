.file "_F_08036E34.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    mov	r8, r1
    ldr	r6, =PlayerDuelData
    ldrh	r0, [r4, #0]
    lsl	r3, r0, #23
    lsr	r1, r3, #24
    movs	r5, #127
    add	r0, r5, #0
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
    ldr	r7, =0x00002B08
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, ip
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r1, r6
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip
    add	r0, r4, #0
    mov	r1, r8
    bl	EffectActivationGatekeeper
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    mov	r1, r8
    bl	F_08030304
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_skip
    .ltorg
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip_2:
    movs	r5, #0
    ldrb	r4, [r4, #0]
    lsl	r3, r4, #31
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r7
    add	r1, r1, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    bge	.L_skip
    ldr	r0, =card_number_to_id
    mov	r8, r0
    add	r4, r7, #0
    ldr	r0, =0x00002824
    add	r7, r6, r0
.L_loop_2:
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r5, r1
    add	r1, r1, r7
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r5, r1
    add	r1, r1, r7
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r2, r2, r0
    add	r2, r2, r6
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =0x00000FF8
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_loop
    add	r5, #1
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    blt	.L_loop_2
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    push	{r4, r5, r6, lr}
    movs	r2, #0
    ldr	r5, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #31
    movs	r4, #1
    ldr	r0, =0x00005610
    add	r6, r5, r0
.L_loop_3:
    lsr	r0, r3, #31
    sub	r0, r4, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r2, r0
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    bne	.L_skip_3
    lsr	r0, r3, #31
    sub	r0, r4, r0
    ldr	r1, =0x00002B08
    mul	r0, r1
    add	r0, r0, r5
    sub	r1, #30
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    asr	r0, r2
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #1
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r2, #1
    cmp	r2, #4
    ble	.L_loop_3
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    ldr	r7, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #31
    lsr	r0, r3, #31
    movs	r6, #1
    sub	r0, r6, r0
    ldr	r4, =0x00002B08
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r5, #63
    add	r0, r5, #0
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip_4
    lsr	r0, r3, #31
    sub	r0, r6, r0
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    add	r0, r5, #0
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #3
    bls	.L_skip_5
.L_skip_4:
    movs	r0, #0
    b	.L_return_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #1
.L_return_3:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00002B08
    mul	r0, r1
    add	r0, r0, r2
    sub	r1, #24
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_6
    movs	r0, #1
    b	.L_return_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #0
.L_return_4:
    bx	lr
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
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
    cmp	r0, #7
    bhi	.L_skip_7
    movs	r0, #0
    b	.L_return_5
    .ltorg
.L_skip_7:
    movs	r0, #1
.L_return_5:
    bx	lr
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r0, =0x00002B08
    mul	r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r0, #0
    bne	.L_skip_8
    movs	r0, #0
    b	.L_return_6
    .ltorg
.L_skip_8:
    movs	r0, #1
.L_return_6:
    bx	lr
