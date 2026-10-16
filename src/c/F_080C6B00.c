#include "global.h"

extern u32 OBJ_PLTT;
extern u32 OBJ_VRAM;
extern u32 PdaScreen;
extern u16 card_total_number;
extern u32 ui_pda_record_digits;
extern u32 ui_pda_record_digits_pal;

s32 F_080C6B00(void) {
    s32 v0;
    u16 *p0;
    v0 = GetCardCollectionCount(0);
    p0 = (u16 *)&PdaScreen;
    p0[6] = F_080F240C(v0 * 124 + v0 << 3, card_total_number);
    p0[7] = GetTimedDuelClearCount() * 5;
    p0[3] = GetDuelStatByType(0, 1);
    p0[4] = GetDuelStatByType(0, 2);
    p0[5] = GetDuelStatByType(0, 3);
    FastClearMemory(224 << 19, 128 << 3);
    F_080E3D74((u32)&OBJ_VRAM + 25024, &ui_pda_record_digits, 11, 2);
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 256, &ui_pda_record_digits_pal, 32);
    F_080C68AC();
    F_080C6A18();
    return 1;
}
