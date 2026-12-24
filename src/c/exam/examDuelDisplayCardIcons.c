#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

extern const struct
{
    u16 unk_0[4];
    u16 unk_8[4];
} table_17D7124;
void F_080A6224(u32 a0, u16 a1);
void F_080A60A0(s16 text, void *tiles, u16 color, u32);
void F_080A6260(s16 text, void *tiles, u16 color, u32);
u32 F_080A8194(struct ObjWindowPiece **sprites, u32 position, u32 size, u32 tile, u32);
void ShowChoiceInColor(u16);

/* loads the pictures of the cards that a question offers, and makes their sprites */
void ExamDuelDisplayCardIcons(void) {
    struct Unk1DC *screen = SysState.unk_1DC;
    u32 i, j;

    F_080A6224(96, 1);
    for (i = 0; i < screen->choice_count; i++) {
        u32 tile, count;

        F_080A60A0(screen->choice_cards[i], (u8 *)&OBJ_VRAM + table_17D7124.unk_0[i] * 32, 32, 1);
        F_080A6260(screen->choice_cards[i], (u8 *)&OBJ_VRAM + (tile = table_17D7124.unk_8[i]) * 32, 96, 1);
        count = F_080A8194(screen->choice_sprites[i], 90 << 16 | 100, 0x50005, tile >> 1, 0x2200);
        for (j = 0; j < count; j++) {
            struct ObjWindowPiece *piece = screen->choice_sprites[i][j];

            piece->unk_14 = (piece->unk_14 & 96) | 2;
            piece = screen->choice_sprites[i][j];
            piece->unk_14 &= 31;
        }
    }
    ShowChoiceInColor(screen->choice);
}
