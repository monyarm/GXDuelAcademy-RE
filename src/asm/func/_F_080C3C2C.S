.file "_F_080C3C2C.S"
.thumb
F_080C3C2C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #46
    cmp	r1, #74
    bne	.L_skip
    movs	r0, #30
    cmp	r1, #74
    bne	.L_skip
    movs	r1, #6
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r1, #5
.L_skip_2:
    bl	F_080F240C
    add	r2, r0, #0
    add	r2, #22
    movs	r3, #0
    b	.L_skip_3
.L_loop_2:
    movs	r4, #0
    ldr	r0, =UnkRam_02019D50
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    cmp	r0, r3
    bne	.L_skip_4
    movs	r4, #128
    lsl	r4, r4, #5
.L_skip_4:
    movs	r5, #0
    lsl	r6, r2, #16
    lsl	r1, r3, #6
    lsl	r0, r4, #16
    add	r7, r2, #0
    add	r7, #16
    add	r3, #1
    mov	r8, r3
    asr	r0, r0, #16
    add	r1, r1, r0
    movs	r0, #128
    lsl	r0, r0, #1
    add	r4, r1, r0
.L_loop:
    lsl	r0, r5, #5
    orr	r0, r6
    movs	r1, #128
    lsl	r1, r1, #3
    add	r2, r4, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	F_080E2DF4
    add	r4, #4
    add	r5, #1
    cmp	r5, #3
    ble	.L_loop
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #46
    cmp	r1, #74
    bne	.L_skip_5
    movs	r0, #30
    cmp	r1, #74
    bne	.L_skip_5
    movs	r1, #6
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r1, #5
.L_skip_6:
    bl	F_080F240C
    add	r2, r7, r0
    mov	r3, r8
.L_skip_3:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_7
    cmp	r3, #4
    ble	.L_loop_2
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    cmp	r3, #3
    ble	.L_loop_2
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
