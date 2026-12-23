#include "global.h"
#include "structs/DuelField.h"

void F_08026AC0(u32, u32, u32);

s32 F_08070CC4(u32 a, u32 b) {
    u8 unused[256];

    switch (DUEL_FIELD->select.unk_5A_1) {
        case 0:
            F_08026AC0(0, 1, b);
            DUEL_FIELD->select.unk_5A_1++;
            return 0;
        default:
            return 1;
    }
}
