.file "_F_0809AAB4.S"
.thumb
F_0809AAB4:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    add	r4, r1, #0
    lsl	r5, r2, #16
    lsr	r5, r5, #16
    ldr	r6, =DuelFieldState + 0x38
    add	r0, r6, #0
    movs	r1, #4
    movs	r2, #1
    bl	ObjAnimeSetAnim
    movs	r1, #140
    lsl	r1, r1, #2
    sub	r1, r1, r7
    lsl	r0, r4, #16
    orr	r1, r0
    add	r0, r6, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    movs	r6, #0
    add	r4, #8
    lsl	r4, r4, #16
.L_loop:
    lsl	r0, r6, #5
    sub	r0, r0, r7
    movs	r1, #142
    lsl	r1, r1, #2
    add	r0, r0, r1
    orr	r0, r4
    movs	r2, #128
    lsl	r2, r2, #3
    add	r1, r2, #0
    add	r2, r5, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    add	r5, #4
    add	r6, #1
    cmp	r6, #3
    ble	.L_loop
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
