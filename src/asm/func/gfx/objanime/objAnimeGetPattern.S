.file "objAnimeGetPattern.S"
.thumb
ObjAnimeGetPattern:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r5, r1, #0
    ldr	r1, [r7, #0]
    ldr	r0, [r1, #0]
    add	r4, r1, r0
    add	r6, r4, #4
    ldrh	r0, [r4, #0]
    cmp	r5, r0
    bcc	.L_skip
    ldr	r0, =str_system_s_opdobj_c
    ldr	r2, =str_ptnno_aob_ptnsect_header_p_ptnsect_ptnnu
    movs	r1, #189
    movs	r3, #1
    bl	AgbAssert
.L_skip:
    lsl	r0, r5, #2
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    add	r0, r4, r0
    str	r0, [r7, #4]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
