.file "_F_080B7F48.S"
.thumb
F_080B7F48:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #24
    mov	r0, sp
    movs	r1, #24
    bl	FastClearMemory
    mov	r2, sp
    ldr	r7, =UnkRam_0202824C
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #4
    add	r0, #4
    movs	r1, #0
    strh	r0, [r2, #0]
    mov	r0, sp
    strh	r1, [r0, #2]
    mov	r1, sp
    movs	r0, #1
    strh	r0, [r1, #4]
    ldr	r1, =deck_screen_records
    ldrh	r2, [r7, #0]
    lsl	r0, r2, #3
    add	r0, r0, r2
    lsl	r0, r0, #3
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    mov	r1, sp
    lsl	r0, r2, #4
    add	r0, #4
    strh	r0, [r1, #8]
    movs	r0, #112
    strh	r0, [r1, #10]
    mov	r4, sp
    ldrb	r0, [r7, #2]
    movs	r1, #10
    bl	F_080F2574
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r2, #179
    lsl	r2, r2, #2
    add	r6, r2, #0
    add	r0, r0, r6
    movs	r1, #192
    lsl	r1, r1, #6
    add	r5, r1, #0
    orr	r0, r5
    strh	r0, [r4, #12]
    mov	r1, sp
    ldrh	r2, [r7, #0]
    lsl	r0, r2, #4
    add	r0, #4
    strh	r0, [r1, #16]
    movs	r0, #120
    strh	r0, [r1, #18]
    mov	r4, sp
    ldrb	r0, [r7, #2]
    movs	r1, #10
    bl	FastModulo
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r0, r0, r6
    orr	r0, r5
    strh	r0, [r4, #20]
.L_skip:
    movs	r0, #224
    lsl	r0, r0, #19
    mov	r1, sp
    movs	r2, #24
    bl	LoadDataInWordChuncks
    add	sp, #24
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
