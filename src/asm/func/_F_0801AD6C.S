.file "_F_0801AD6C.S"
.thumb
F_0801AD6C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #16
    add	r6, r0, #0
    add	r4, r1, #0
    movs	r1, #255
    add	r0, sp, #12
    strb	r1, [r0, #0]
    ldr	r0, =0x0000144D
    mov	r9, r0
    movs	r0, #128
    lsl	r0, r0, #9
    lsl	r0, r6
    lsr	r5, r0, #16
    movs	r1, #14
    mov	r8, r1
    str	r1, [sp, #0]
    movs	r7, #0
    str	r7, [sp, #4]
    mov	r0, r9
    movs	r1, #255
    add	r2, r5, #0
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r4, #0
    beq	.L_skip
    movs	r0, #41
    cmp	r6, #0
    beq	.L_skip_2
    ldr	r0, =0x00008029
.L_skip_2:
    lsl	r1, r4, #16
    lsr	r1, r1, #16
    lsr	r2, r4, #16
    bl	DrawDialogueNumber
    mov	r2, r8
    str	r2, [sp, #0]
    str	r7, [sp, #4]
    add	r0, sp, #12
    str	r0, [sp, #8]
    mov	r0, r9
    movs	r1, #255
    add	r2, r5, #0
    movs	r3, #1
    bl	F_08010A30
    add	r5, r0, #0
    cmp	r5, #0
    ble	.L_skip
    add	r0, sp, #12
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip
    add	r0, sp, #12
    ldrb	r1, [r0, #0]
    add	r0, r6, #0
    bl	F_0801AAA4
    lsl	r1, r5, #5
    mov	r8, r1
    cmp	r5, #0
    ble	.L_skip_3
    movs	r7, #1
    add	r4, r5, #0
.L_loop:
    sub	r0, r7, r6
    movs	r1, #250
    lsl	r1, r1, #1
    bl	F_0801ABF0
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop
.L_skip_3:
    ldr	r3, =PlayerDuelData
    movs	r0, #1
    sub	r0, r0, r6
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r1, r1, r3
    mov	r2, r8
    sub	r0, r2, r5
    lsl	r0, r0, #2
    add	r0, r0, r5
    lsl	r0, r0, #2
    ldr	r1, [r1, #0]
    cmp	r1, r0
    bhi	.L_skip
    ldr	r2, =UnkRam_02019EE0
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #18
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =0x00005634
    add	r2, r3, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =0x00005636
    add	r1, r3, r2
    ldr	r0, =0xFFFF807F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
.L_skip:
    add	sp, #16
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
