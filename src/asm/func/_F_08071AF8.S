.file "_F_08071AF8.S"
.thumb
F_08071AF8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r0, =UnkRam_0201A664
    ldr	r4, =PlayerDuelData
    ldr	r2, =0x0000562C
    add	r1, r4, #0
    bl	LoadDataInWordChuncks
    movs	r6, #0
    add	r7, r4, #0
    movs	r0, #44
    add	r0, r0, r7
    mov	r8, r0
.L_loop:
    ldr	r1, =0x00005610
    add	r0, r7, r1
    add	r0, r6, r0
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r0, r1, r7
    add	r0, #51
    ldrb	r3, [r0, #0]
    lsl	r0, r3, #26
    cmp	r0, #0
    bge	.L_skip
    lsl	r0, r3, #27
    cmp	r0, #0
    blt	.L_skip
    mov	r0, r8
    add	r5, r1, r0
    ldr	r4, [r5, #0]
    bl	F_080E5740
    movs	r1, #120
    bl	F_080F24A4
    mul	r4, r0
    add	r0, r4, #0
    movs	r1, #100
    bl	F_080F240C
    str	r0, [r5, #0]
.L_skip:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
