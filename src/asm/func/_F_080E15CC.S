.file "_F_080E15CC.S"
.thumb
F_080E15CC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    movs	r3, #0
    ldr	r0, =starter_deck_table
    mov	r9, r0
    movs	r2, #12
    add	r2, r9
    mov	sl, r2
.L_loop_2:
    lsl	r1, r3, #4
    mov	r2, r9
    add	r0, r1, r2
    ldr	r6, [r0, #0]
    mov	r0, r9
    add	r0, #4
    add	r0, r1, r0
    ldr	r2, [r0, #0]
    mov	r0, r9
    add	r0, #8
    add	r0, r1, r0
    ldr	r0, [r0, #0]
    add	r1, sl
    ldr	r7, [r1, #0]
    add	r3, #1
    mov	r8, r3
    cmp	r0, #0
    ble	.L_skip
    add	r4, r2, #0
    add	r5, r0, #0
.L_loop:
    ldr	r1, [r4, #0]
    ldr	r2, [r4, #4]
    add	r0, r6, #0
    bl	AddCopiesToSavedDeck
    add	r4, #8
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop
.L_skip:
    lsl	r0, r6, #3
    add	r0, r0, r6
    lsl	r0, r0, #2
    ldr	r1, =UnkRam_02004AE8
    add	r0, r0, r1
    add	r1, r7, #0
    bl	StrCopy
    mov	r3, r8
    cmp	r3, #3
    bls	.L_loop_2
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
