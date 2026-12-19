#include "global.h"
#include "structs/TextState.h"

extern u32 str_there_are_no_cards;

struct Off0
{
    u8 _pad0[8];
    u8 m8;
};
void F_080D4C44(u16 a0) {
    s32 v0;
    ((struct Off0 *)&TextState)->m8 = 2 | ((struct Off0 *)&TextState)->m8;
    F_080DF004(29, 2, 1, 12);
    v0 = GetTextWidth(&str_there_are_no_cards);
    F_080E03B8((168 - v0) / 2 + 65, 3, 8193, &str_there_are_no_cards);
    F_080E03B8((168 - v0) / 2 + 65, 3, 15, &str_there_are_no_cards);
    if (a0 == 1) {
        F_080E0A84((u32)&VRAM + 57920, 0);
        F_080B2D54();
    } else {
        F_080E0A84((u32)&VRAM + 46784, 0);
        F_080B2BC0();
    }
}
