.file "_F_080EC104.S"
.thumb
F_080EC104:
    push	{r4, r5, r6, lr}
    sub	sp, #4
    ldr	r2, =MapScreen
    ldr	r0, [r2, #0]
    asr	r0, r0, #4
    movs	r3, #8
    ldrsh	r1, [r2, r3]
    sub	r0, r0, r1
    cmp	r0, #8
    ble	.L_skip
    add	r5, r2, #0
    ldr	r6, =SaveData + SaveData_room + 0x1
.L_loop:
    movs	r1, #8
    ldrsh	r0, [r5, r1]
    add	r0, #248
    asr	r4, r0, #3
    movs	r1, #128
    lsl	r1, r1, #1
    bl	Mod
    add	r2, r0, #0
    asr	r2, r2, #3
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #26
    lsr	r0, r0, #30
    movs	r1, #32
    str	r1, [sp, #0]
    add	r1, r4, #0
    movs	r3, #64
    bl	F_080EBFF8
    ldrh	r0, [r5, #8]
    add	r0, #8
    strh	r0, [r5, #8]
    ldr	r0, [r5, #0]
    asr	r0, r0, #4
    movs	r2, #8
    ldrsh	r1, [r5, r2]
    sub	r0, r0, r1
    cmp	r0, #8
    bgt	.L_loop
.L_skip:
    ldr	r2, =MapScreen
    movs	r3, #8
    ldrsh	r0, [r2, r3]
    lsl	r0, r0, #4
    ldr	r1, [r2, #0]
    cmp	r0, r1
    ble	.L_skip_2
    add	r5, r2, #0
    ldr	r6, =SaveData + SaveData_room + 0x1
.L_loop_2:
    movs	r1, #8
    ldrsh	r0, [r5, r1]
    add	r4, r0, #0
    sub	r4, #8
    asr	r4, r4, #3
    add	r0, #248
    movs	r1, #128
    lsl	r1, r1, #1
    bl	Mod
    add	r2, r0, #0
    asr	r2, r2, #3
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #26
    lsr	r0, r0, #30
    movs	r1, #32
    str	r1, [sp, #0]
    add	r1, r4, #0
    movs	r3, #64
    bl	F_080EBFF8
    ldrh	r0, [r5, #8]
    sub	r0, #8
    strh	r0, [r5, #8]
    movs	r1, #8
    ldrsh	r0, [r5, r1]
    lsl	r0, r0, #4
    ldr	r1, [r5, #0]
    cmp	r0, r1
    bgt	.L_loop_2
.L_skip_2:
    add	sp, #4
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
