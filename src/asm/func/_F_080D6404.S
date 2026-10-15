.file "_F_080D6404.S"
.thumb
    push	{r4, lr}
    ldr	r0, =OBJ_PLTT + 0x60
    ldr	r4, =ui_password_ui_password_digits_pal_glow_0
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_PLTT + 0x80
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_PLTT + 0xA0
    ldr	r1, =ui_password_ui_password_digits_pal_empty_slot
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_PLTT + 0xC0
    ldr	r4, =ui_password_ui_password_digits_pal_entered
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_PLTT + 0xE0
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x1000
    ldr	r1, =ui_password_ui_password_digits
    movs	r2, #24
    movs	r3, #4
    bl	F_080E3D74
    ldr	r0, =OBJ_PLTT + 0x20
    ldr	r1, =ui_password_ui_password_digits_pal_main
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x200
    ldr	r1, =ui_ui_elements
    movs	r2, #16
    movs	r3, #4
    bl	F_080E3D74
    ldr	r0, =OBJ_PLTT + 0x100
    ldr	r1, =ui_password_swirl_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x1300
    ldr	r4, =ui_password_swirl
    add	r1, r4, #0
    movs	r2, #8
    movs	r3, #3
    bl	F_080E3D74
    ldr	r0, =OBJ_VRAM + 0x800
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
