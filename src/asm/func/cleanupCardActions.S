.file "cleanupCardActions.S"
.thumb
CleanupCardActions:
    push	{r4, r5, lr}
    ldr	r5, =UnkRam_020214E0
    ldr	r0, =0x00000D64
    add	r4, r5, r0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
    strb	r0, [r4, #0]
    ldr	r1, =0x00000964
    add	r0, r5, r1
    movs	r1, #128
    lsl	r1, r1, #1
    bl	FastClearMemory
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
