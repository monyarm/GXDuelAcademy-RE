#include "global.h"
#include "game/name_entry.h"
#include "game/text.h"
#include "structs/TextState.h"

extern const u16 keyboard_jp_0[], keyboard_jp_1[], keyboard_jp_2[], keyboard_jp_3[], keyboard_jp_4[],
    keyboard_jp_5[];

const char *GetNameEntryWord(u16 list, u32 place);
void DrawShadowedCharacter(u32 two_bytes, u32 code, u16 x, u16 y);

#define ROWS         6
#define KEYBOARD_END (u16) - 1
#define ROW_HEIGHT   16
#define PANEL_WIDTH  21 /* tiles */
#define PANEL_HEIGHT 13
#define FIRST_TILE   29

/* one of the row's two words */
#define DRAW_WORD()                                                   \
    for (i = 0; i < 8; i++) {                                         \
        u32 code = *(s8 *)word >= 0 ? *word : word[0] << 8 | word[1]; \
                                                                      \
        if (*word == 0) break;                                        \
        if (code >= 0x80) {                                           \
            DrawShadowedCharacter(1, code, x, y);                     \
            x += 16;                                                  \
            word += 2;                                                \
            i++;                                                      \
        } else {                                                      \
            DrawShadowedCharacter(0, code, x, y);                     \
            x += 8;                                                   \
            word++;                                                   \
        }                                                             \
    }

/* the letters or words of the page */
void DrawNameEntryPage(void) {
    u16 wide = IS_WIDE_LETTER_PAGE(NAME_ENTRY_SCREEN->page);
    u16 *cell; /* of the keyboard, then of the map */
    s32 y, x, row, i;
    u16 tile;

    TextState.large = 1;
    InitTextCanvas(PANEL_WIDTH, PANEL_HEIGHT);
    switch (NAME_ENTRY_SCREEN->page) {
        case 0:
            cell = (u16 *)keyboard_jp_0;
            break;
        case 1:
            cell = (u16 *)keyboard_jp_1;
            break;
        case 3:
            cell = (u16 *)keyboard_jp_2;
            break;
        case 2:
            cell = (u16 *)keyboard_jp_3;
            break;
        case 4:
            cell = (u16 *)keyboard_jp_4;
            break;
        case 5:
            cell = (u16 *)keyboard_jp_5;
            break;
        case 6:
            cell = (u16 *)keyboard_jp_0;
            break;
    }
    y = 2;
    if (!IS_WORD_PAGE(NAME_ENTRY_SCREEN->page)) {
        s32 ended = 0;

        for (row = 0; row < ROWS; row++) {
            if (wide) x = 2;
            else x = 1;
            for (i = 0; i < 10; i++) {
                u16 code = *cell++;

                if (code == KEYBOARD_END) {
                    ended = 1;
                    break;
                }
                if (wide) {
                    DrawShadowedCharacter(1, code, x, y);
                } else {
                    DrawShadowedCharacter(0, (u8)code, x, y);
                    DrawShadowedCharacter(0, code >> 8, x + 8, y);
                }
                x += 16;
                if (i == 4) x += 8;
            }
            if (ended) break;
            y += ROW_HEIGHT;
        }
    } else {
        u16 list = NAME_ENTRY_SCREEN->page - 6;

        for (row = 0; row < ROWS; row++) {
            const u8 *word;

            x = 2;
            word = (const u8 *)GetNameEntryWord(list, row * 2);

            if (word == NULL) break;
            DRAW_WORD()

            x = 90;
            word = (const u8 *)GetNameEntryWord(list, row * 2 + 1);
            if (word == NULL) break;
            DRAW_WORD()
            y += ROW_HEIGHT;
        }
    }
    CopyTextToBg(BG_TILE_ADDRESS(2, FIRST_TILE), 0);
    cell = BG_MAP_CELL(2, 7, 4);
    tile = FIRST_TILE;
    for (row = 0; row < PANEL_HEIGHT; row++) {
        for (i = 0; i < PANEL_WIDTH; i++) cell[i] = tile++;
        cell += 32;
    }
}
