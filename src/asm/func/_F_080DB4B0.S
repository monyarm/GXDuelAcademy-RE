.file "_F_080DB4B0.S"
.thumb
F_080DB4B0:
    push	{r4, r5, r6, lr}
    add	r2, r0, #0
    ldr	r1, =sine_table
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    asr	r0, r0, #2
    neg	r6, r0
    movs	r4, #0
    add	r0, r2, #0
    add	r0, #16
    lsl	r5, r0, #24
.L_loop:
    add	r0, r6, #0
    add	r1, r4, #0
    lsr	r2, r5, #24
    bl	DrawObjectOnCircle
    add	r4, #1
    cmp	r4, #7
    ble	.L_loop
    ldr	r0, =EndingScreen + EndingScreen_objects + 20
    bl	ObjAnimeUpdate
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
