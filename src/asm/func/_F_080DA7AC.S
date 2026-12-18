.file "_F_080DA7AC.S"
.thumb
F_080DA7AC:
    push	{r4, r5, r6, r7, lr}
    add	r3, r0, #0
    lsl	r2, r2, #16
    lsr	r7, r2, #16
    lsl	r0, r3, #16
    lsr	r0, r0, #10
    ldr	r2, =VRAM + 0xF800
    add	r4, r0, r2
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #0
    movs	r2, #0
    mov	ip, r2
.L_loop_2:
    add	r5, r3, #1
    add	r6, r1, #1
    add	r3, r4, #0
    movs	r2, #29
.L_loop:
    cmp	r7, #0
    bne	.L_skip
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_2
    .ltorg
.L_skip:
    mov	r1, ip
.L_skip_2:
    strh	r1, [r3, #0]
    add	r3, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop
    add	r3, r5, #0
    cmp	r3, #31
    ble	.L_skip_3
    ldr	r4, =VRAM + 0xF800
    movs	r3, #0
    b	.L_skip_4
    .ltorg
.L_skip_3:
    add	r4, #64
.L_skip_4:
    add	r1, r6, #0
    cmp	r1, #1
    ble	.L_loop_2
    movs	r1, #0
    add	r0, r4, #0
    add	r0, #58
.L_loop_3:
    strh	r1, [r0, #0]
    sub	r0, #2
    cmp	r0, r4
    bge	.L_loop_3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
