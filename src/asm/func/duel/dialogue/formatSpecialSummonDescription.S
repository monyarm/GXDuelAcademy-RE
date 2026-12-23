.file "formatSpecialSummonDescription.S"
.thumb
FormatSpecialSummonDescription:
    push	{r4, r5, r6, lr}
    sub	sp, #256
    add	r6, r1, #0
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_skip_2
.L_skip:
    ldr	r0, =token_records_lookup
    sub	r4, #1
    lsl	r4, r4, #4
    add	r4, r4, r0
    ldr	r5, =str_will_special_summon_due_to_the_effect_of
    ldrh	r0, [r4, #0]
    bl	CardIdToNumber
    ldr	r1, =card_name_offsets_lookup
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    ldr	r0, =card_names
    add	r2, r2, r0
    mov	r0, sp
    add	r1, r5, #0
    bl	ReplaceStringInTemplate2
    ldr	r1, =type_ptr_table_main + 0x64
    ldrb	r2, [r4, #8]
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    add	r0, r6, #0
    mov	r1, sp
    bl	ReplaceStringInTemplate2
    ldr	r1, =type_ptr_table_main
    ldrh	r2, [r4, #8]
    lsr	r0, r2, #8
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    mov	r0, sp
    add	r1, r6, #0
    bl	ReplaceStringInTemplate2
    ldrh	r2, [r4, #10]
    add	r0, r6, #0
    mov	r1, sp
    bl	ReplaceNumberInTemplate
    ldrh	r2, [r4, #12]
    mov	r0, sp
    add	r1, r6, #0
    bl	ReplaceNumberInTemplate
    ldrh	r2, [r4, #14]
    add	r0, r6, #0
    mov	r1, sp
    bl	ReplaceNumberInTemplate
    movs	r0, #1
.L_skip_2:
    add	sp, #256
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
