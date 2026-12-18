.file "_F_080C13CC.S"
.thumb
F_080C13CC:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    ldr	r3, =CardListScreen
    ldr	r1, =bg_pda_maps
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #0
    movs	r2, #128
    lsl	r2, r2, #5
    add	r5, r2, #0
.L_loop_2:
    add	r4, r0, #1
    movs	r2, #29
.L_loop:
    ldrh	r6, [r1, #0]
    add	r0, r5, r6
    strh	r0, [r3, #0]
    add	r1, #2
    add	r3, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop
    add	r3, #4
    add	r0, r4, #0
    cmp	r0, #19
    ble	.L_loop_2
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
