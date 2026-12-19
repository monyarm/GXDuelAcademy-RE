.thumb
D_097D948C:
    .word F_0800BC30+1, F_0800BC40+1, F_0800BC50+1, F_0800BC60+1
    .word NULL
D_097D94A0:   @ 16 bit numbers (1 << n) of a flag word; F_0800F8C4 clears them all, _F_0808C178 picks one
    .hword 1, 2, 3, 4, 5, 6, 7, 8
    .hword 9, 10, 11, 14, 15, 16, 17, 21
D_097D94C0:
    .word F_08064B20+1, F_08063DC0+1, F_080652C0+1, F_08074A4C+1
    .word F_08071E94+1, AiRunStep+1, F_08074AE8+1, F_08064388+1
    .word F_08065BF8+1, NULL
D_097D94E8:
    .word F_08025CA8+1, F_08022C90+1, F_08064B20+1, F_08063DC0+1
    .word F_080652C0+1, StateMachineBattlePhase+1, F_08064388+1, F_08065BF8+1
    .word F_0806652C+1, F_08025D58+1, NULL, F_080048A8+1
    .word F_0800496C+1, F_080049B0+1
    .word NULL
