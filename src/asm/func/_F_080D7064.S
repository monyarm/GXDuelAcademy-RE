.file "_F_080D7064.S"
.thumb
    push	{lr}
    ldr	r0, =0x05000260
    ldr	r1, =0x0952A168
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06010800
    ldr	r1, =0x09529E68
    movs	r2, #12
    movs	r3, #2
    bl	F_080E3D74
    ldr	r0, =0x05000220
    ldr	r1, =0x09529BA8
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06010200
    ldr	r1, =ui_ui_elements
    movs	r2, #16
    movs	r3, #6
    bl	F_080E3D74
    ldr	r0, =0x05000240
    ldr	r1, =0x09529E48
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06010020
    ldr	r1, =0x09529BC8
    movs	r2, #10
    movs	r3, #2
    bl	F_080E3D74
    ldr	r0, =0x05000200
    ldr	r1, =0x0952AA88
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06011000
    ldr	r1, =0x0952A188
    movs	r2, #18
    movs	r3, #4
    bl	F_080E3D74
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
