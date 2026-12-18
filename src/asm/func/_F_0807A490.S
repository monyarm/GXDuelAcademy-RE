.file "_F_0807A490.S"
.thumb
F_0807A490:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r8, r0
    ldr	r0, =deck_char_table
    mov	r2, r8
    lsl	r1, r2, #3
    add	r1, r1, r0
    ldr	r7, [r1, #0]
    ldr	r0, [r7, #8]
    mov	sl, r0
    movs	r6, #0
    ldr	r0, =UnkRam_02019EE0
    ldr	r1, =PlayerDuelData
    mov	r9, r1
    add	r4, r7, #0
    add	r5, r0, #4
.L_loop:
    ldrh	r0, [r4, #0]
    stmia	r5!, {r0}
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r6
    add	r0, r9
    ldrh	r1, [r4, #0]
    str	r1, [r0, #0]
    add	r0, r6, #0
    bl	F_08099BD0
    add	r4, #2
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop
    ldr	r2, =UnkRam_02020C88
    movs	r0, #49
    neg	r0, r0
    ldrb	r1, [r2, #6]
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r2, #6]
    ldr	r0, [r7, #4]
    bl	F_08025664
    movs	r6, #0
    ldr	r0, [r7, #12]
    mov	r2, r8
    lsl	r2, r2, #3
    mov	r9, r2
    cmp	r6, r0
    bge	.L_skip
    mov	r5, sl
.L_loop_2:
    ldrb	r0, [r5, #2]
    lsl	r4, r0, #31
    lsr	r4, r4, #31
    ldrh	r0, [r5, #0]
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    bl	F_0800F9DC
    add	r5, #8
    add	r6, #1
    ldr	r0, [r7, #12]
    cmp	r6, r0
    blt	.L_loop_2
.L_skip:
    movs	r0, #0
    bl	F_08010270
    movs	r0, #1
    bl	F_08010270
    ldr	r4, =UnkRam_0200A220
    add	r0, r4, #0
    movs	r1, #12
    bl	FastClearMemory
    mov	r1, r8
    strh	r1, [r4, #4]
    ldr	r0, =deck_char_table
    add	r0, #4
    add	r0, r9
    ldr	r0, [r0, #0]
    str	r0, [r4, #0]
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
