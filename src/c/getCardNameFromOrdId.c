#include "global.h"

extern u32 BaseMemoryAddr;

extern u32 card_name_offsets;

extern s32 card_name_offsets_jp[];

extern u32 card_names;

extern u32 card_names_jp;

extern u32 rom_game_code;

struct Off0
{
    u8 _pad0[1];
    u8 m1;
};

s32 GetCardNameFromOrdId(u32 a0) {
    s32 v0;
    int new_var;
    s32 v1;
    if (((((u32)((u16 *)(&rom_game_code))[1]) >> 8) == 74) &&
        ((1 & ((struct Off0 *)(&BaseMemoryAddr))->m1) != 0)) {
        v1 = card_name_offsets_jp[a0];
        v0 = &card_names_jp;
    } else {
        new_var = ((u32)(&card_name_offsets)) + (-4);
        v1 = ((s32 *)new_var)[a0];
        v0 = &card_names;
    }
    return v1 + v0;
}
