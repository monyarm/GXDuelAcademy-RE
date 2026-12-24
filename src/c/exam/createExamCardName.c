#include "global.h"
#include "structs/Sprite.h"
#include "game/text.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"
#include "structs/TextState.h"

u32 DrawOutlinedCharacter(const u8 **text, s32 x);
s32 GetSjisGlyphWidth(void);
s32 GetCharacterWidth(void);

/* makes the sprites with the name of the chosen card */
void CreateExamCardName(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    s32 x = 8;
    u32 i;

    screen->card_name = (const u8 *)screen->choice_texts[screen->choice];
    screen->card_name_scroll = 0;
    screen->card_name_width = GetTextWidth(screen->card_name) + 2;
    screen->card_name_scrolls = 0;
    TextState.large = 1;
    TextState.wrap = 0;
    SELECT_FONT_GLYPHS();
    InitTextCanvasClip(30, 2, 0, 2);
    while (*screen->card_name && x < 224) x += DrawOutlinedCharacter(&screen->card_name, x);
    CopyTextToObj((u8 *)&OBJ_VRAM + 0x7800, 0);
    if (x > 162) {
        screen->card_name_scrolls = 1;
        screen->card_name_wait = 60;
    }
    if (x > 223) {
        x -= 224;
        if ((s8)screen->card_name[-2] < 0) {
            screen->card_name -= 2;
            screen->card_name_x = x - GetSjisGlyphWidth();
        } else {
            screen->card_name -= 1;
            screen->card_name_x = x - GetCharacterWidth();
        }
    }
    for (i = 0; i < 7; i++) {
        s32 place = i * 32;

        screen->card_name_sprites[i] = AllocateSprite(place + 76, 138, i * 4 + 960);
        screen->card_name_sprites[i]->shape = SPRITE_SHAPE(32, 16);
        screen->card_name_sprites[i]->palette = 15;
        SET_SPRITE_PRIORITY(screen->card_name_sprites[i], 2);
        SET_SPRITE_ORDER(screen->card_name_sprites[i], 1);
        screen->card_name_places[i] = place;
    }
    screen->show_card_name = 0;
    screen->card_name_shown = 1;
}
