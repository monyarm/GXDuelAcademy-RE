.file "_F_080315DC.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #40
    mov	sl, r0
    add	r5, r1, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r8, r2
    movs	r6, #0
    ldr	r0, =PlayerDuelData
    movs	r1, #11
    mul	r1, r5
    ldr	r2, =0x00005610
    add	r0, r0, r2
    add	r4, r1, r0
.L_loop:
    ldrb	r1, [r4, #0]
    cmp	r1, #255
    beq	.L_skip
    mov	r3, r8
    cmp	r3, #0
    beq	.L_skip_2
    mov	r0, sl
    bl	F_08031540
    b	.L_skip_3
    .ltorg
.L_skip_2:
    add	r0, r5, #0
    mov	r2, sl
    bl	F_0803123C
.L_skip_3:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_4
.L_skip:
    add	r4, #1
    add	r6, #1
    cmp	r6, #9
    ble	.L_loop
    ldr	r4, =PlayerDuelData
    ldr	r7, =0x0000562E
    add	r0, r4, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    mov	r9, r4
    cmp	r0, r5
    bne	.L_skip_5
    movs	r6, #0
    ldr	r3, =0x00002B08
    add	r0, r5, #0
    mul	r0, r3
    add	r0, r9
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    b	.L_skip_6
    .ltorg
.L_loop_2:
    add	r0, r5, #0
    mul	r0, r3
    add	r0, r6, r0
    ldr	r2, =0x00002824
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    beq	.L_skip_7
    mov	r3, r8
    cmp	r3, #0
    beq	.L_skip_8
    mov	r0, sl
    bl	F_08031540
    b	.L_skip_9
    .ltorg
.L_skip_8:
    add	r0, r5, #0
    mov	r2, sl
    bl	F_0803123C
.L_skip_9:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_4
.L_skip_7:
    add	r6, #1
    ldr	r4, =PlayerDuelData
    ldr	r3, =0x00002B08
    add	r0, r5, #0
    mul	r0, r3
    add	r0, r0, r4
    ldrb	r7, [r0, #27]
    lsr	r2, r7, #7
.L_skip_6:
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r6, r1
    blt	.L_loop_2
.L_skip_5:
    mov	r0, r8
    cmp	r0, #0
    bne	.L_skip_10
    mov	r8, r9
    ldr	r0, =0x0000562E
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	r0, r5
    bne	.L_skip_10
    movs	r6, #0
    ldr	r1, =0x00002B08
    mov	ip, r1
    mov	r0, ip
    mul	r0, r5
    add	r0, r8
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip_10
    mov	r2, sp
    str	r2, [sp, #28]
    movs	r0, #1
    add	r3, r5, #0
    and	r3, r0
    str	r3, [sp, #36]
    ldr	r4, =card_number_to_id
    mov	r9, r4
.L_loop_3:
    mov	r0, ip
    mul	r0, r5
    add	r0, r6, r0
    ldr	r1, =0x00002924
    add	r1, r8
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_11
    mov	r1, sp
    mov	r0, sl
    ldmia	r0!, {r3, r4, r7}
    stmia	r1!, {r3, r4, r7}
    ldmia	r0!, {r3, r4, r7}
    stmia	r1!, {r3, r4, r7}
    lsl	r7, r2, #1
    ldr	r1, =0xFFFFFE01
    add	r0, r1, #0
    ldr	r3, [sp, #28]
    ldrh	r3, [r3, #0]
    and	r0, r3
    orr	r0, r7
    ldr	r4, [sp, #28]
    strh	r0, [r4, #0]
    movs	r7, #2
    neg	r7, r7
    add	r0, r7, #0
    ldrb	r1, [r4, #0]
    and	r0, r1
    ldr	r3, [sp, #36]
    orr	r0, r3
    strb	r0, [r4, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r4, ip
    mul	r4, r1
    add	r1, r4, #0
    add	r0, r0, r1
    add	r0, r8
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001181
    cmp	r1, r0
    beq	.L_skip_12
    ldr	r0, =0x00001775
    cmp	r1, r0
    bne	.L_skip_11
.L_skip_12:
    mov	r0, sp
    movs	r1, #0
    bl	F_08030834
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_11
.L_skip_4:
    movs	r0, #1
    b	.L_skip_13
    .ltorg
.L_skip_11:
    add	r6, #1
    ldr	r7, =PlayerDuelData
    mov	r8, r7
    ldr	r0, =0x00002B08
    mov	ip, r0
    mov	r0, ip
    mul	r0, r5
    add	r0, r8
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_3
.L_skip_10:
    movs	r0, #0
.L_skip_13:
    add	sp, #40
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
    push	{lr}
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    add	r2, r0, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_14
    movs	r0, #1
    b	.L_return
.L_skip_14:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
