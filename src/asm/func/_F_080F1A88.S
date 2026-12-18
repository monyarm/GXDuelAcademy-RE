.file "_F_080F1A88.S"
.thumb
F_080F1A88:
    push	{r4, r5, lr}
    add	r4, r0, #0
    movs	r3, #7
    ldr	r0, =UnkRam_03000D6C
F_080F1A90:
    movs	r1, #140
    lsl	r1, r1, #1
F_080F1A94:
    add	r2, r0, r1
    movs	r5, #128
    ldrb	r1, [r2, #31]
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r1, #14
    ldrsh	r0, [r2, r1]
    cmp	r0, r4
    bne	.L_skip
    ldr	r0, =sound_channel_map
    ldrb	r1, [r0, #7]
    b	.L_skip_2
    .ltorg
.L_skip:
    sub	r2, #40
    sub	r3, #1
    cmp	r3, #3
    ble	.L_skip_3
    ldrb	r1, [r2, #31]
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r1, #14
    ldrsh	r0, [r2, r1]
    cmp	r0, r4
    bne	.L_skip
    ldr	r0, =sound_channel_map
    add	r0, r3, r0
    ldrb	r1, [r0, #0]
.L_skip_2:
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    ldr	r1, =UnkRam_03000EE8
    add	r2, r0, r1
    ldrb	r1, [r2, #14]
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, [r2, #0]
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
