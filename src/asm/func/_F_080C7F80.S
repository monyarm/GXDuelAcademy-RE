.file "_F_080C7F80.S"
.thumb
F_080C7F80:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r4, r1, #0
    movs	r1, #1
    bl	F_080E592C
    ldr	r2, =SaveData
    sub	r1, r4, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldrh	r1, [r0, #4]
    lsr	r0, r1, #3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r0, #1
    cmp	r0, #254
    ble	.L_skip
    ldr	r1, =UnkRam_02019D70
    movs	r0, #8
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
.L_skip:
    add	r0, r4, #0
    movs	r1, #1
    bl	F_080E58B8
    bl	UpdateHeadChecksum
    bl	WriteSaveData
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
