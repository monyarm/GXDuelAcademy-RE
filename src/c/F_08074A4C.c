#include "global.h"

extern u32 AiState;
extern s32 ai_group_handler_ptrs[];
struct Off0
{
    u8 m0;
    u8 m1;
    u8 m2;
    u8 m3;
    u8 m4;
    u8 m5;
    u8 m6;
    u8 m7;
    u8 m8;
    u8 m9;
    u8 mA;
};
s32 CallFunctionBxR0(void);
s32 HasMonsterThatCanAttack(s32);
s32 F_08074A4C(void) {
    s32 v0;
    v0 = ai_group_handler_ptrs[((struct Off0 *)(&AiState))->m1];
    if (v0 != 0) {
        v0 = CallFunctionBxR0();
        if ((v0 << 16) != 0) {
            ((struct Off0 *)(&AiState))->m2 = 0;
            ((struct Off0 *)(&AiState))->m3 = 0;
            ((struct Off0 *)(&AiState))->m4 = 0;
            ((struct Off0 *)(&AiState))->m5 = 0;
            ((struct Off0 *)(&AiState))->mA = 0;
            ((struct Off0 *)(&AiState))->m6 = 0;
            ((struct Off0 *)(&AiState))->m1 = ((struct Off0 *)(&AiState))->m1 + 1;
        }
        return 0;
    } else {
        if ((HasMonsterThatCanAttack(1) << 16) == 0) {
            ((struct Off0 *)(&AiState))->m0 = ((struct Off0 *)(&AiState))->m0 + 2;
        }
        return 1;
    }
}
