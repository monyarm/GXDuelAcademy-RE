.file "_F_0803ED14.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r8, r0
    movs	r0, #8
    mov	r1, r8
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r2, #0
.L_loop_2:
    cmp	r2, #0
    beq	.L_skip_2
    mov	r3, r8
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r5, r0, #31
    b	.L_skip_3
.L_skip_2:
    mov	r1, r8
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r5, r1, r0
.L_skip_3:
    movs	r7, #0
    add	r2, #1
    mov	sl, r2
    lsl	r2, r5, #16
    mov	r9, r2
.L_loop:
    add	r0, r5, #0
    add	r1, r7, #0
    bl	F_0800E874
    cmp	r0, #0
    beq	.L_skip_4
    add	r0, r5, #0
    add	r1, r7, #0
    bl	F_0800E888
    cmp	r0, #0
    bne	.L_skip_4
    movs	r0, #1
    mov	r3, r8
    ldrb	r3, [r3, #0]
    and	r0, r3
    movs	r1, #1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r1, =0x00008001
.L_skip_5:
    lsl	r2, r7, #24
    lsr	r2, r2, #16
    add	r0, r1, #0
    mov	r3, r9
    lsr	r1, r3, #16
    bl	DrawDialogueNumber
    movs	r1, #58
    cmp	r5, #0
    beq	.L_skip_6
    ldr	r1, =0x0000803A
.L_skip_6:
    lsl	r0, r7, #16
    lsr	r6, r0, #16
    add	r0, r1, #0
    add	r1, r6, #0
    movs	r2, #0
    bl	DrawDialogueNumber
    mov	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r4, r0, #31
    lsr	r4, r4, #31
    add	r0, r5, #0
    movs	r1, #0
    add	r2, r7, #0
    bl	F_0800E6A0
    add	r1, r0, #0
    add	r0, r4, #0
    bl	F_0801AA64
    movs	r0, #58
    cmp	r5, #0
    beq	.L_skip_7
    ldr	r0, =0x0000803A
.L_skip_7:
    add	r1, r6, #0
    movs	r2, #0
    bl	DrawDialogueNumber
.L_skip_4:
    add	r7, #1
    cmp	r7, #10
    ble	.L_loop
    mov	r2, sl
    cmp	r2, #1
    ble	.L_loop_2
.L_skip:
    movs	r0, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
