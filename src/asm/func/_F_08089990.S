.file "_F_08089990.S"
.thumb
F_08089990:
#define TABLE_BASE r8
    push {r4, r5, r6, r7, lr}
    mov r7, r8
    push {r7}
    add r2, r0, #0
    add r7, r1, #0
    mov r5, #0
    ldr r0, =font_desc_height
    mov TABLE_BASE, r0
    ldr r0, =TextState
    ldrb r4, [r0, #8]
    lsl r6, r4, #31
.L_Loop:
    lsl r1, r4, #30
    lsr r1, r1, #31
    lsl r1, r1, #2
    lsr r0, r6, #31
    lsl r0, r0, #3
    add r1, r1, r0
    add r1, TABLE_BASE
    ldr r1, [r1, #0]
    add r0, r2, #0
    bl F_080F2574
    add r2, r0, #0
    add r0, r5, r7
    lsl r0, r0, #24
    lsr r5, r0, #24
    cmp r2, #0
    bne .L_Loop
    add r0, r5, #0
    pop {r3}
    mov r8, r3
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
    .ltorg
