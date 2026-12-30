#include "global.h"
#include "structs/TextState.h"
#include "game/bg.h"
#include "game/card.h"
#include "game/text.h"
#include "lesson_titles.h"
#include "structs/TimedDuelScreen.h"

void FastClearMemory(void *dst, s32 size);
void ReplaceCardIdInTemplate(char *dst, const char *src);

#define TITLE_TILE 0x31B
#define DIGIT_TILE 2
#define DRAW_TITLE(title)                        \
    if (GetTextWidth(title) > 232) too_wide = 1; \
    DrawText(8, 3, TEXT_LIGHT_GRAY, title);      \
    DrawText(8, 2, TEXT_BLUE, title)

/* a puzzle's number and title; a title wider than the screen goes on on the next screen of the background, which
   then scrolls (ChoosePuzzle) */
void ShowPuzzleTitle(u16 number, u16 puzzle) {
    char titles[2][0x400];
    s32 too_wide = 0;
    u16 *plate = (u16 *)BG_MAP(1);
    s32 has_cards = 0;
    u16 *map;
    s32 i;
    u16 *digit;
    s32 tile;

    REG_BG3HOFS = 0;
    TimedDuelScreen.scroll_background = 0;
    map = BG_MAP_CELL(4, 0, 15);
    FastClearMemory(map, 0x140);
    TextState.large = 1;
    TextState.pixels_4bpp = 1;
    InitTextCanvas(64, 2);
    switch (puzzle) {
        TOPIC_WITH_1_CARD_CASES
        ReplaceCardIdInTemplate(titles[0], lesson_topic_titles[puzzle]);
        has_cards = 1;
        break;
        TOPIC_WITH_2_CARDS_CASES
        ReplaceCardIdInTemplate(titles[1], lesson_topic_titles[puzzle]);
        ReplaceCardIdInTemplate(titles[0], titles[1]);
        has_cards = 1;
        break;
        TOPIC_WITH_3_CARDS_CASES
        ReplaceCardIdInTemplate(titles[0], lesson_topic_titles[puzzle]);
        ReplaceCardIdInTemplate(titles[1], titles[0]);
        ReplaceCardIdInTemplate(titles[0], titles[1]);
        has_cards = 1;
        break;
    }
    if (has_cards) {
        DRAW_TITLE(titles[0]);
    } else {
        DRAW_TITLE(lesson_topic_titles[puzzle]);
    }
    CopyTextToBg(BG_TILE_ADDRESS(1, TITLE_TILE), 0);
    TextState.pixels_4bpp = 0;

    plate += 16 * 32;
    plate[1] = MAP_TILE(12, 3);
    plate[2] = MAP_TILE(13, 3);
    map += 2 * 32;
    digit = plate + 5;
    for (i = 2; i >= 0; i--) {
        *digit = MAP_TILE(number % 10 + DIGIT_TILE, 3);
        number /= 10;
        digit--;
    }
    tile = TITLE_TILE;
    for (i = 0; i < 32; i++) map[i] = tile + i;
    for (i = 0; i < 32; i++) map[i + 32] = tile + i + 64;
    if (too_wide) {
        map += 32 * 32;
        FastClearMemory(map, 0x140);
        for (i = 0; i < 32; i++) map[i] = tile + i + 32;
        for (i = 0; i < 32; i++) map[i + 32] = tile + i + 96;
        TimedDuelScreen.scroll_background = 1;
        TimedDuelScreen.background_x = 0;
    }
}
