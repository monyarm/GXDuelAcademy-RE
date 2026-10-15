.file "_F_080D6404.S"
.thumb
    push	{r4, lr}
    ldr	r0, =0x05000260
    ldr	r4, =ui_password_ui_password_digits_pal_glow_0
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x05000280
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x050002A0
    ldr	r1, =ui_password_ui_password_digits_pal_empty_slot
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x050002C0
    ldr	r4, =ui_password_ui_password_digits_pal_entered
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x050002E0
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06011000
    ldr	r1, =ui_password_ui_password_digits
    movs	r2, #24
    movs	r3, #4
    bl	F_080E3D74
    ldr	r0, =0x05000220
    ldr	r1, =ui_password_ui_password_digits_pal_main
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06010200
    ldr	r1, =ui_ui_elements
    movs	r2, #16
    movs	r3, #4
    bl	F_080E3D74
    ldr	r0, =0x05000300
    ldr	r1, =ui_password_swirl_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06011300
    ldr	r4, =ui_password_swirl
    add	r1, r4, #0
    movs	r2, #8
    movs	r3, #3
    bl	F_080E3D74
    ldr	r0, =0x06010800
    movs	r1, #192
    lsl	r1, r1, #2
    add	r4, r4, r1
    add	r1, r4, #0
    movs	r2, #8
    movs	r3, #1
    bl	F_080E3D74
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
