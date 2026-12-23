#include "global.h"
#include "structs/SaveData.h"

#define CASE(n, f)      \
    case n:             \
        text = f(slot); \
        break
u32 F_080CB1B8(s32), F_080CB238(s32), F_080CB2E8(s32), F_080CB314(s32), F_080CB360(s32), F_080CB3EC(s32),
    F_080CB430(s32), F_080CB470(s32), F_080CB494(s32), F_080CB50C(s32), F_080CB56C(s32), F_080CB5D4(s32),
    F_080CB5F4(s32), F_080CB614(s32), F_080CB6DC(s32), F_080CB724(s32), F_080CB76C(s32), F_080CB7B4(s32),
    F_080CB800(s32), F_080CB834(s32), F_080CB888(s32), F_080CB8D4(s32), F_080CB8D8(s32), F_080CB8DC(s32),
    F_080CB8E0(s32), F_080CB8E4(s32), F_080CB8E8(s32), F_080CB920(s32), F_080CB924(s32), F_080CB934(s32);

/* the text that a character has for their mail (or whatever else unk_4E9C keeps) */
void F_080CB938(s32 character, s32 slot) {
    u32 text = 0;

    switch (character) {
        CASE(1, F_080CB1B8);
        CASE(2, F_080CB238);
        CASE(3, F_080CB2E8);
        CASE(4, F_080CB314);
        CASE(5, F_080CB360);
        CASE(6, F_080CB3EC);
        CASE(7, F_080CB430);
        CASE(8, F_080CB470);
        CASE(9, F_080CB494);
        CASE(10, F_080CB50C);
        CASE(11, F_080CB56C);
        CASE(12, F_080CB5D4);
        CASE(13, F_080CB5F4);
        CASE(14, F_080CB614);
        CASE(15, F_080CB6DC);
        CASE(16, F_080CB724);
        CASE(17, F_080CB76C);
        CASE(18, F_080CB7B4);
        CASE(19, F_080CB800);
        CASE(20, F_080CB834);
        CASE(21, F_080CB888);
        CASE(23, F_080CB8D4);
        CASE(24, F_080CB8D8);
        CASE(25, F_080CB8DC);
        CASE(26, F_080CB8E0);
        CASE(27, F_080CB8E4);
        CASE(31, F_080CB8E8);
        CASE(32, F_080CB920);
        CASE(33, F_080CB924);
        CASE(35, F_080CB934);
    }
    SaveData.unk_4E9C[slot].unk_2 = text;
}
