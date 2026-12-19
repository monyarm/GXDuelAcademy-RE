.file "_F_080ECCDC.S"
.thumb
F_080ECCDC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r7, r0, #0
    ldr	r6, =UnkRam_03002E70
    ldr	r0, =0x00008080
    mov	r8, r0
    ldr	r5, =ScreenWork
    ldr	r4, =location_thumb_root
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =UnkRam_0200384D - BaseMemoryAddr
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #26
    lsr	r0, r2, #30
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    lsl	r3, r7, #2
    add	r0, r3, r0
    ldr	r1, [r0, #0]
    add	r1, #4
    lsr	r2, r2, #30
    lsl	r2, r2, #2
    add	r2, r2, r4
    ldr	r0, [r2, #0]
    add	r3, r3, r0
    ldr	r0, [r3, #0]
    ldr	r2, [r0, #0]
    add	r0, r5, #0
    bl	LoadDataInWordChuncks
    movs	r1, #0
    ldr	r2, =0x00000BFF
.L_loop:
    ldrh	r0, [r5, #0]
    add	r0, r8
    strh	r0, [r5, #0]
    add	r5, #2
    add	r1, #1
    cmp	r1, r2
    bls	.L_loop
    movs	r0, #0
    strh	r7, [r6, #16]
    strh	r0, [r6, #18]
    movs	r1, #240
    strh	r1, [r6, #8]
    ldr	r0, [r6, #0]
    strh	r1, [r0, #0]
    ldr	r1, [r6, #4]
    ldrh	r0, [r6, #8]
    add	r0, #64
    strh	r0, [r1, #0]
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
