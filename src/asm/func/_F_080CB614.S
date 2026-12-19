.file "_F_080CB614.S"
.thumb
F_080CB614:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    movs	r4, #0
    ldr	r6, =BaseMemoryAddr
    ldr	r0, =0x00004D94
    add	r1, r6, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r4, =0x00000139
.L_skip:
    cmp	r4, #0
    bne	.L_skip_2
    movs	r0, #14
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #4
    ble	.L_skip_3
    movs	r0, #15
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #4
    ble	.L_skip_3
    cmp	r5, #2
    bne	.L_skip_3
    ldr	r0, =UnkRam_0200384D - BaseMemoryAddr
    add	r1, r6, r0
    movs	r0, #48
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #32
    bne	.L_skip_3
    movs	r0, #8
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #8
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r4, =0x0000024D
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    bl	F_080E5740
    ldr	r1, =0x0000FFFF
    and	r1, r0
    add	r0, r1, #0
    movs	r1, #3
    bl	Mod
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r4, =0x0000024D
.L_skip_3:
    cmp	r4, #0
    bne	.L_skip_2
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #26
    lsr	r0, r1, #28
    cmp	r0, #2
    bhi	.L_skip_5
    movs	r4, #200
    lsl	r4, r4, #1
    b	.L_skip_2
    .ltorg
.L_skip_5:
    lsr	r0, r1, #28
    cmp	r0, #10
    bhi	.L_skip_2
    movs	r4, #240
.L_skip_2:
    add	r0, r4, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
