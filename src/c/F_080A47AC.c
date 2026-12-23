#include "global.h"
#include "structs/SysState.h"
#include "structs/TextState.h"
#include "structs/Unk1DC.h"

extern const struct
{
    u16 unk_0[4];
    u16 unk_8[4];
} table_17D7124;

s32 F_080A8194(u32, u32, u32, u32, u32);
void F_080A8360(void *, u32, u32);
void F_080A6038(s32 picture, s32 color, u16 for_objects);

/* shows a choice that is a card in colour */
void F_080A47AC(u32 n) {
    struct Unk1DC *screen = SysState.unk_1DC;
    s32 value = F_080A8194(0, 0, 0x50005, 0, 0x2000);

    n = screen->choice_count - 1 > n ? n : screen->choice_count - 1;
    F_080A6038(screen->choice_cards[n], 32, 1);
    F_080A8360(screen->choice_sprites[n], value, table_17D7124.unk_0[n] >> 1);
}
