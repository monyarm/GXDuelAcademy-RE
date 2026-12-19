.file "_F_0809CC60.S"
.thumb
F_0809CC60:
    push	{r4, r5, lr}
    ldr	r4, =VRAM + 0xE036
    ldr	r5, =0x00000109
    ldr	r0, =VRAM + 0xA120
    ldr	r3, =clock_period_icons
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =UnkRam_0200384D - BaseMemoryAddr
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsl	r2, r1, #26
    lsr	r1, r2, #30
    lsl	r1, r1, #2
    add	r1, r1, r3
    ldr	r1, [r1, #0]
    add	r1, #4
    lsr	r2, r2, #30
    lsl	r2, r2, #2
    add	r2, r2, r3
    ldr	r2, [r2, #0]
    ldr	r2, [r2, #0]
    bl	LoadDataInWordChuncks
    movs	r0, #0
    movs	r1, #208
    lsl	r1, r1, #8
    add	r3, r1, #0
.L_loop_2:
    movs	r1, #0
    add	r2, r0, #1
.L_loop:
    add	r0, r5, #0
    orr	r0, r3
    strh	r0, [r4, #0]
    add	r4, #2
    add	r0, r5, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r1, #1
    cmp	r1, #2
    bls	.L_loop
    add	r4, #58
    add	r0, r2, #0
    cmp	r0, #2
    bls	.L_loop_2
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
