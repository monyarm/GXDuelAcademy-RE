.file "_F_080E8B30.S"
.thumb
.L_loop:
    push	{r4, r5, lr}
    sub	sp, #4
    ldr	r0, =0x06001900
    ldr	r1, =0x0972D2CC
    movs	r2, #135
    lsl	r2, r2, #6
    bl	LoadDataInWordChuncks
    ldr	r0, =0x050000C0
    ldr	r1, =0x097341FC
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r0, =0x0600D800
    ldr	r1, =0x09732EBC
    ldr	r5, =0x0000141E
    movs	r4, #199
    str	r4, [sp, #0]
    add	r2, r5, #0
    movs	r3, #0
    bl	F_080DC76C
    ldr	r0, =0x0600D000
    ldr	r1, =0x0973381C
    str	r4, [sp, #0]
    add	r2, r5, #0
    movs	r3, #0
    bl	F_080DC76C
    ldr	r0, =0x06003AC0
    ldr	r1, =0x0972F48C
    movs	r2, #150
    lsl	r2, r2, #6
    bl	LoadDataInWordChuncks
    ldr	r0, =0x0600E800
    ldr	r1, =0x09733CCC
    ldr	r2, =0x000001D5
    str	r2, [sp, #0]
    add	r2, r5, #0
    movs	r3, #0
    bl	F_080DC76C
    add	sp, #4
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
