.file "_F_080C16EC.S"
.thumb
F_080C16EC:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    movs	r0, #48
    cmp	r1, #7
    bhi	.L_skip
    movs	r0, #112
    mul	r0, r1
    asr	r1, r0, #3
    movs	r0, #160
    sub	r0, r0, r1
.L_skip:
    movs	r4, #0
    lsl	r6, r0, #16
    movs	r5, #24
.L_loop:
    add	r0, r5, #0
    orr	r0, r6
    lsl	r2, r4, #3
    movs	r1, #144
    lsl	r1, r1, #1
    add	r2, r2, r1
    movs	r3, #160
    lsl	r3, r3, #7
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #192
    bl	AddOamEntry
    add	r5, #64
    add	r4, #1
    cmp	r4, #2
    ble	.L_loop
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
