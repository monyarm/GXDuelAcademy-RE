#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

void F_080A6224(u32 a0, u16 a1);
void F_080A60A0(s16 text, void *tiles, u16 color, u32);
void F_080A6260(s16 text, void *tiles, u16 color, u32);
void ShowChoiceInColor(u16);

/* loads the pictures of the cards that a question offers, and makes their sprites */
void ExamDuelDisplayCardIcons(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 i, j;

    F_080A6224(96, 1);
    for (i = 0; i < screen->choice_count; i++) {
        u32 tile, count;

        F_080A60A0(screen->choice_cards[i], (u8 *)&OBJ_VRAM + exam_choice_tiles.color[i] * 32, 32, 1);
        F_080A6260(screen->choice_cards[i], (u8 *)&OBJ_VRAM + (tile = exam_choice_tiles.dimmed[i]) * 32, 96,
                   1);
        count = CreateSprites(screen->choice_sprites[i], 90 << 16 | 100, 0x50005, tile >> 1, 0x2200);
        for (j = 0; j < count; j++) {
            struct Sprite *piece = screen->choice_sprites[i][j];

            SET_SPRITE_ORDER(piece, 2);
            piece = screen->choice_sprites[i][j];
            SET_SPRITE_PRIORITY(piece, 0);
        }
    }
    ShowChoiceInColor(screen->choice);
}
