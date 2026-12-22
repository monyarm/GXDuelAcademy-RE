.file "effectReturnSpellTrapsToHand.S"
.thumb
.balign 4
EffectReturnSpellTrapsToHand:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_5
    bl	CleanupCardActions
    movs	r1, #0
    ldr	r0, .L_data_1
    mov	r9, r0
.L_loc_2:
    add	r0, r1, #1
    mov	r8, r0
    movs	r0, #11
    mul	r1, r0
    ldr	r0, .L_data_2
    add	r0, r9
    add	r5, r1, r0
    movs	r6, #10
.L_loc_3:
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_loc_4
    add	r0, r7, #0
    add	r1, r4, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_loc_4
    ldrh	r1, [r7, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    movs	r1, #4
    bl	SendCardToGraveyard
.L_loc_4:
    add	r5, #1
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loc_3
    mov	r1, r8
    cmp	r1, #1
    ble	.L_loc_2
    bl	ProcessCardActions
.L_loc_5:
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
.L_data_1:
    .word Duelist
.L_data_2:
    .word 0x00005610
