.file "_F_080D9398.S"
.thumb
    push	{lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    sub	r0, #4
    cmp	r0, #8
    bhi	.L_case_3
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_3
    .word .L_case_2
    .word .L_case_3
    .word .L_case_2
    .word .L_case_4
    .word .L_case_5
.L_case:
    ldr	r0, =str_select_a_pack
    add	r1, r0, #0
    add	r1, #16
    bl	CardShopDialogueOptions
    b	.L_case_3
    .ltorg
.L_case_2:
    ldr	r0, =str_yes
    add	r1, r0, #4
    bl	CardShopDialogueOptions
    b	.L_case_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r0, =str_yes_i_do
    add	r1, r0, #0
    add	r1, #12
    bl	CardShopDialogueOptions
    b	.L_case_3
    .ltorg
.L_case_5:
    ldr	r0, =str_use_password_machine
    add	r1, r0, #0
    add	r1, #210
    bl	CardShopDialogueOptions
.L_case_3:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
