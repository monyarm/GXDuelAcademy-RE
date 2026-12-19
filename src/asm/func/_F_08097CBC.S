.file "_F_08097CBC.S"
.thumb
F_08097CBC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    neg	r5, r0
    orr	r5, r0
    asr	r5, r5, #31
    movs	r0, #128
    lsl	r0, r0, #3
    and	r5, r0
    ldr	r0, =0x00200010
    movs	r2, #192
    add	r1, r5, #0
    orr	r1, r2
    movs	r2, #192
    bl	F_080E30D8
    ldr	r0, =0x00200050
    ldr	r2, =0x00008080
    add	r1, r2, #0
    add	r4, r5, #0
    orr	r4, r1
    add	r1, r4, #0
    movs	r2, #200
    bl	F_080E30D8
    ldr	r0, =0x00400050
    movs	r2, #132
    lsl	r2, r2, #1
    add	r1, r4, #0
    bl	F_080E30D8
    ldr	r0, =0x00600010
    movs	r3, #129
    lsl	r3, r3, #7
    add	r1, r3, #0
    add	r4, r5, #0
    orr	r4, r1
    movs	r2, #160
    lsl	r2, r2, #1
    add	r1, r4, #0
    bl	F_080E30D8
    ldr	r0, =0x00600030
    movs	r2, #162
    lsl	r2, r2, #1
    add	r1, r4, #0
    bl	F_080E30D8
    ldr	r0, =0x00600050
    movs	r2, #64
    add	r1, r5, #0
    orr	r1, r2
    movs	r2, #164
    lsl	r2, r2, #1
    bl	F_080E30D8
    ldr	r0, =DuelFieldState
    add	r0, #45
    ldrb	r1, [r0, #0]
    movs	r2, #0
    ldr	r7, =0x00004040
    add	r0, r7, #0
    orr	r5, r0
    str	r5, [sp, #0]
    b	.L_skip
    .ltorg
.L_loop_2:
    movs	r4, #0
    lsl	r0, r2, #3
    mov	r8, r0
    lsl	r7, r1, #4
    str	r7, [sp, #8]
    add	r1, #1
    mov	r9, r1
    add	r2, #1
    mov	sl, r2
    add	r3, #49
    movs	r5, #104
    ldr	r0, [sp, #0]
    lsl	r6, r0, #16
.L_loop:
    movs	r0, #0
    ldrsb	r0, [r3, r0]
    add	r0, #16
    add	r0, r8
    lsl	r0, r0, #16
    orr	r0, r5
    lsl	r2, r4, #2
    movs	r1, #200
    lsl	r1, r1, #2
    add	r2, r2, r1
    ldr	r7, [sp, #8]
    add	r2, r7, r2
    movs	r7, #224
    lsl	r7, r7, #7
    add	r1, r7, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    lsr	r1, r6, #16
    str	r3, [sp, #4]
    bl	AddOamEntry
    add	r5, #32
    add	r4, #1
    ldr	r3, [sp, #4]
    cmp	r4, #3
    ble	.L_loop
    mov	r1, r9
    cmp	r1, #14
    bne	.L_skip_2
    movs	r1, #0
.L_skip_2:
    mov	r2, sl
.L_skip:
    ldr	r3, =DuelFieldState
    ldr	r0, [r3, #52]
    cmp	r0, #14
    ble	.L_skip_3
    movs	r0, #14
.L_skip_3:
    cmp	r2, r0
    blt	.L_loop_2
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
