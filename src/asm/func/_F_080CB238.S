.file "_F_080CB238.S"
.thumb
F_080CB238:
    push	{r4, r5, lr}
    movs	r5, #0
    ldr	r4, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    cmp	r0, #10
    bhi	.L_skip
    ldr	r0, =UnkRam_0200384D - BaseMemoryAddr
    add	r1, r4, r0
    movs	r0, #48
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #2
    movs	r1, #6
    bl	GetDuelStatByType
    cmp	r0, #0
    ble	.L_skip
    movs	r0, #7
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r4, r4, r1
    ldr	r0, [r4, #0]
    movs	r1, #2
    bl	F_080E6670
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, [r4, #0]
    movs	r1, #1
    bl	F_080E6670
    cmp	r0, #0
    bne	.L_skip
    bl	F_080E5740
    ldr	r1, =0x0000FFFF
    and	r1, r0
    add	r0, r1, #0
    movs	r1, #3
    bl	Mod
    cmp	r0, #0
    bne	.L_skip
    ldr	r5, =0x00000231
.L_skip:
    cmp	r5, #0
    bne	.L_skip_2
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #26
    lsr	r0, r1, #28
    cmp	r0, #2
    bhi	.L_skip_3
    movs	r5, #30
    b	.L_skip_2
    .ltorg
.L_skip_3:
    lsr	r0, r1, #28
    movs	r5, #42
    cmp	r0, #10
    bhi	.L_skip_2
    movs	r5, #36
.L_skip_2:
    add	r0, r5, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
