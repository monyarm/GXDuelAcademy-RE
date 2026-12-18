.file "_F_080C2940.S"
.thumb
F_080C2940:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    mov	ip, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r3, r1, #0
    lsl	r2, r2, #16
    lsr	r0, r2, #16
    cmp	r1, #2
    beq	.L_skip
    cmp	r1, #2
    bgt	.L_skip_2
    cmp	r1, #1
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_2:
    cmp	r3, #3
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    ldr	r6, =ui_pda_duelist_icons
    movs	r1, #29
    movs	r2, #232
    lsl	r2, r2, #7
    add	r6, r6, r2
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r6, =ui_pda_duelist_icons_gray
    movs	r1, #7
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r6, =ui_pda_duelist_icons_gray
    movs	r1, #7
    movs	r2, #224
    lsl	r2, r2, #5
    add	r6, r6, r2
    b	.L_skip_6
    .ltorg
.L_skip_4:
    ldr	r6, =ui_pda_duelist_icons
    movs	r1, #29
.L_skip_6:
    lsl	r0, r0, #8
    add	r6, r6, r0
    movs	r0, #0
    lsl	r1, r1, #8
    mov	r8, r1
.L_loop_2:
    add	r7, r0, #1
    mov	r4, ip
    add	r3, r6, #0
    movs	r5, #127
.L_loop:
    ldrb	r2, [r3, #0]
    ldrh	r0, [r3, #0]
    lsr	r1, r0, #8
    cmp	r2, #0
    beq	.L_skip_7
    add	r0, r2, #0
    add	r0, #32
    lsl	r0, r0, #24
    lsr	r2, r0, #24
.L_skip_7:
    cmp	r1, #0
    beq	.L_skip_8
    add	r0, r1, #0
    add	r0, #32
    lsl	r0, r0, #24
    lsr	r1, r0, #24
.L_skip_8:
    lsl	r0, r1, #8
    orr	r0, r2
    strh	r0, [r4, #0]
    add	r4, #2
    add	r3, #2
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    movs	r2, #128
    lsl	r2, r2, #3
    add	ip, r2
    add	r6, r8
    add	r0, r7, #0
    cmp	r0, #3
    ble	.L_loop_2
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
