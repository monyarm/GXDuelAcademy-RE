#include "global.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelSettings.h"

void AddOamEntry(u32 position, u32 attr, u16 tile);

/* the choice of who goes first: the chosen one in front in its own colors */
void F_0809A9EC(s32 y) {
    s32 i;

    ObjAnimeSetAnim(&DuelFieldState.unk_38, 3, 1);
    ObjAnimeDraw(&DuelFieldState.unk_38, (y + 128) << 16, 0, 2);
    for (i = 0; i < 4; i++) {
        AddOamEntry(i * 32 | (y + 136) << 16, 0x4080,
                    (DuelSettings.choice ? 0xA400 : 0x400) | (0x350 + i * 4));
        AddOamEntry((120 + i * 32) | (y + 136) << 16, 0x4080,
                    (!DuelSettings.choice ? 0xA400 : 0x400) | (0x390 + i * 4));
    }
}
