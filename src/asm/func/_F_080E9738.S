.file "_F_080E9738.S"
.thumb
F_080E9738:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    movs	r2, #0
    ldr	r4, =lesson_chapter_start
.L_loop:
    add	r1, r2, #1
    lsl	r0, r1, #1
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    cmp	r3, r0
    bcs	.L_skip
    lsl	r0, r2, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip:
    add	r2, r1, #0
    cmp	r2, #10
    ble	.L_loop
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
