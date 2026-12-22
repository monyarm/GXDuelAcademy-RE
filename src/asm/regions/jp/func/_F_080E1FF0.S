.file "_F_080E1FF0.S"
.thumb
.balign 4
F_080E1FF0:
    push	{r4, r5, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    b	.L_loc_6
.L_loc_2:
    cmp	r0, #37
    bne	.L_loc_5
    ldrb	r0, [r4, #1]
    cmp	r0, #100
    bne	.L_loc_5
    movs	r0, #0
    strb	r0, [r5, #0]
    add	r4, #2
    ldr	r1, .L_data_1
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_3
    add	r0, r5, #0
    add	r1, r2, #0
    bl	F_080E1E44
    b	.L_loc_4
    .hword 0x0000   @ pad
.L_data_1:
    .word SaveData
.L_loc_3:
    add	r0, r5, #0
    add	r1, r2, #0
    bl	StringConcatenateWithInt
.L_loc_4:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	StrCat
    b	.L_loc_7
.L_loc_5:
    ldrb	r0, [r4, #0]
    strb	r0, [r5, #0]
    add	r4, #1
    add	r5, #1
.L_loc_6:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loc_2
.L_loc_7:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000
