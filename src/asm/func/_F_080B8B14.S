.file "_F_080B8B14.S"
.thumb
    push	{r4, lr}
    movs	r4, #160
    lsl	r4, r4, #19
    ldr	r1, =ui_system_debug_font_pal
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r1, =0x00007FFF
    add	r0, r1, #0
    strh	r0, [r4, #20]
    movs	r1, #0
    strh	r1, [r4, #22]
    ldr	r2, =0x00005294
    add	r0, r2, #0
    strh	r0, [r4, #26]
    movs	r2, #248
    lsl	r2, r2, #7
    add	r0, r2, #0
    strh	r0, [r4, #28]
    movs	r0, #31
    strh	r0, [r4, #30]
    strh	r1, [r4, #4]
    strh	r1, [r4, #6]
    strh	r1, [r4, #8]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
