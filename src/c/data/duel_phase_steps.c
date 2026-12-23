#include "global.h"
#include "game/steps.h"

u16 F_0800BC30(void);
u16 F_0800BC40(void);
u16 F_0800BC50(void);
u16 F_0800BC60(void);
u16 F_08064B20(void);
u16 F_08063DC0(void);
u16 F_080652C0(void);
u16 F_08074A4C(void);
u16 F_08071E94(void);
u16 AiRunStep(void);
u16 F_08074AE8(void);
u16 F_08064388(void);
u16 F_08065BF8(void);
u16 F_08025CA8(void);
u16 F_08022C90(void);
u16 StateMachineBattlePhase(void);
u16 F_0806652C(void);
u16 F_08025D58(void);
u16 F_080048A8(void);
u16 F_0800496C(void);
u16 F_080049B0(void);

/* F_0800BC70 */
const StepFunc duel_end_steps[] = {
    F_0800BC30, F_0800BC40, F_0800BC50, F_0800BC60, NULL,
};

/* 16 bit numbers of a flag word: F_0800F8C4 clears all the flags, F_0808C178 picks one */
const u16 D_097D94A0[] = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 14, 15, 16, 17, 21};

/* F_08021F80 */
const StepFunc ai_phase_steps[] = {
    F_08064B20, F_08063DC0, F_080652C0, F_08074A4C, F_08071E94,
    AiRunStep,  F_08074AE8, F_08064388, F_08065BF8, NULL,
};

/* F_08026250; behind its end lies a list no code uses */
const StepFunc duel_phase_steps[] = {
    F_08025CA8, F_08022C90, F_08064B20, F_08063DC0, F_080652C0, StateMachineBattlePhase,
    F_08064388, F_08065BF8, F_0806652C, F_08025D58, NULL,       F_080048A8,
    F_0800496C, F_080049B0, NULL,
};
