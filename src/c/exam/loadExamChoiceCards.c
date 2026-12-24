#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

void LoadGrayColors(u32 a0, u16 a1);
void LoadExamCard(s16 text, void *tiles, u16 color, u32);
void LoadDimmedExamCard(s16 text, void *tiles, u16 color, u32);
void ShowChoiceInColor(u16);

/* loads the pictures of the cards that a question offers, and makes their sprites */
void LoadExamChoiceCards(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 i, j;

    LoadGrayColors(96, 1);
    for (i = 0; i < screen->choice_count; i++) {
        u32 tile, count;

        LoadExamCard(screen->choice_cards[i], (u8 *)&OBJ_VRAM + exam_choice_tiles.color[i] * 32, 32, 1);
        LoadDimmedExamCard(screen->choice_cards[i],
                           (u8 *)&OBJ_VRAM + (tile = exam_choice_tiles.dimmed[i]) * 32, 96, 1);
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
