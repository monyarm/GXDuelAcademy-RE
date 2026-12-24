#include "global.h"
#include "game/text.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"
#include "structs/TextState.h"

u32 DrawOutlinedCharacter(const u8 **text, s32 x);
s32 GetSjisGlyphWidth(void);
s32 GetCharacterWidth(void);
void FreeExamCardName(void);
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

/* a sprite that has left is drawn again with the next part of the name; returns 1 at the end of the name */
s32 ScrollExamCardName(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 i;

    if (screen->card_name_shown && screen->card_name_scrolls) {
        if (screen->card_name_wait > 0) {
            screen->card_name_wait--;
            return 0;
        }
        screen->card_name_scroll += 2;
        if (screen->card_name_scroll > screen->card_name_width + 32) {
            FreeExamCardName();
            return 1;
        }
        for (i = 0; i < 7; i++) {
            s32 x, place;

            if (screen->card_name_scroll - screen->card_name_places[i] > 32) {
                u8 *tiles = (u8 *)&OBJ_VRAM + screen->card_name_sprites[i]->tile * 32;
                u8 *buffer = TextState.pixels + 0xFE80;

                TextState.large = 1;
                TextState.wrap = 0;
                SELECT_FONT_GLYPHS();
                InitTextCanvasClip(6, 2, 0, 2);
                if (*screen->card_name) {
                    s32 width = DrawOutlinedCharacter(&screen->card_name, screen->card_name_x);

                    x = screen->card_name_x + width;
                    while (*screen->card_name && x < 32) {
                        width = DrawOutlinedCharacter(&screen->card_name, x);
                        x += width;
                    }
                }
                if (x > 31) {
                    x -= 32;
                    if ((s8)screen->card_name[-2] < 0) {
                        screen->card_name -= 2;
                        screen->card_name_x = x - GetSjisGlyphWidth();
                    } else {
                        screen->card_name -= 1;
                        screen->card_name_x = x - GetCharacterWidth();
                    }
                }
                CopyTextToBg(buffer, 0);
                LoadDataInWordChuncks(tiles, buffer, 128);
                tiles += 0x400;
                buffer += 192;
                LoadDataInWordChuncks(tiles, buffer, 128);
                screen->card_name_places[i] += 224;
            }
            place = i * 32 - screen->card_name_scroll;
            while (place < -32) place += 224;
            screen->card_name_sprites[i]->x = place + 76;
        }
    }
    return 0;
}
