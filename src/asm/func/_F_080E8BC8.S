.file "_F_080E8BC8.S"
.thumb
    push	{r4, r5, lr}
    sub	sp, #4
    ldr	r0, =0x06001900
    ldr	r1, =0x0972ADEC
    ldr	r2, =0x000024E0
    bl	LoadDataInWordChuncks
    ldr	r0, =0x0600D800
    ldr	r1, =0x09732A0C
    ldr	r5, =0x0000141E
    movs	r4, #199
    str	r4, [sp, #0]
    add	r2, r5, #0
    movs	r3, #0
    bl	F_080DC76C
    ldr	r0, =0x050000C0
    ldr	r1, =0x0973417C
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r0, =0x0600D000
    ldr	r1, =0x0973336C
    str	r4, [sp, #0]
    add	r2, r5, #0
    movs	r3, #0
    bl	F_080DC76C
    add	sp, #4
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
