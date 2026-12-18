.file "_F_080DDD58.S"
.thumb
F_080DDD58:
    push	{r4, r5, lr}
    movs	r5, #0
    ldr	r4, =UnkRam_03000270
    ldr	r2, =0x0000035E
    add	r1, r4, r2
    strh	r5, [r1, #0]
    add	r2, #2
    add	r1, r4, r2
    movs	r2, #12
    bl	F_080F21FC
    movs	r1, #0
    movs	r0, #215
    lsl	r0, r0, #2
    add	r4, r4, r0
.L_loop:
    ldrh	r2, [r4, #0]
    add	r0, r2, r5
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r4, #2
    add	r1, #1
    cmp	r1, #9
    bls	.L_loop
    ldr	r0, =UnkRam_03000270
    mvn	r1, r5
    ldr	r2, =0x0000035E
    add	r0, r0, r2
    strh	r1, [r0, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
