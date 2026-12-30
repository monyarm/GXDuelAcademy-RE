#include "global.h"
#include "structs/TextState.h"
#include "game/card_name.h"
#include "structs/CardDetailScreen.h"
#include "structs/SaveData.h"

const char *GetTokenName(u16 token);
const char *GetTokenNameKana(u16 token);

#define NAME_TILE    0x182
#define NAME_ROW     18
#define NAME_OUTLINE (TEXT_OUTLINE | TEXT_DARK_GRAY)

#define SELECT_WIDE_FONT()    \
    {                         \
        TextState.ascii = 0;  \
        TextState.large = 1;  \
        SELECT_FONT_GLYPHS(); \
    }

/* in the middle; one wider than the screen gets room to scroll */
#define PLACE_NAME()           \
    if (width < 224) {         \
        x = 120 - width / 2;   \
        InitTextCanvas(32, 2); \
    } else {                   \
        x = 2;                 \
        InitTextCanvas(64, 2); \
        scrolls = 1;           \
    }

static inline u16 *CellOf(u16 x, u16 y) {
    return BG_MAP_CELL(1, x, y);
}

/* the name of the card or Token the screen shows */
void DrawCardDetailName(void) {
    s32 width = 0;
    s32 x = 2, y = 1;
    s32 scrolls = 0;
    s32 row, i;
    const u8 *name;

    if (CardDetailScreen.is_token) {
        if (CardDetailScreen.japanese_names) name = GetTokenNameKana(CardDetailScreen.card);
        else name = GetTokenName(CardDetailScreen.card);
    } else if (CardDetailScreen.japanese_names)
        name = card_names_jp + card_name_offsets_jp[CardDetailScreen.card];
    else name = card_names + card_name_offsets_lookup[CardDetailScreen.card];

    if (IS_JAPANESE_ROM()) {
        const u8 *at = name;

        SELECT_WIDE_FONT()
        for (width = 0; *at != 0; at += 2) width += GetSjisGlyphWidth(SJIS_CODE(at));
    } else {
        const u8 *at = name;

        while (*at != 0) {
            u8 letter = *at;

            if (!REGION_JP && !IS_ASCII(at)) {
                u16 code = letter << 8 | at[1];

                SELECT_WIDE_FONT()
                width += GetSjisGlyphWidth(code);
                at += 2;
            } else {
                if (!REGION_JP) TextState.ascii = 1;
                /* capitals too are counted as of the smaller font */
                if (toupper_table[letter] != letter) {
                    TextState.large = 0;
                    SELECT_FONT_GLYPHS();
                } else {
                    TextState.large = 0;
                    SELECT_FONT_GLYPHS();
                }
                width += GetCharacterWidth() + 1;
                at++;
            }
        }
    }
    CardDetailScreen.text_width = width;

    if (IS_JAPANESE_ROM()) {
        const u8 *at = name;

        SELECT_WIDE_FONT()
        PLACE_NAME()
        while (*at != 0) {
            u32 code = SJIS_CODE(at);
            s32 advance = GetSjisGlyphWidth(code);

            DrawSjisGlyph(code, x, y, NAME_OUTLINE);
            DrawSjisGlyph(code, x, y, TEXT_WHITE);
            x += advance;
            at += 2;
        }
    } else {
        const u8 *at = name;

        TextState.large = 1;
        SELECT_FONT_GLYPHS();
        PLACE_NAME()
        if (!REGION_JP) y = 1;
        while (*at != 0) {
            u8 letter = *at;

            if (!REGION_JP && !IS_ASCII(at)) {
                u16 code = letter << 8 | at[1];
                s32 advance = GetSjisGlyphWidth(code);

                SELECT_WIDE_FONT()
                DrawSjisGlyph(code, x, y, NAME_OUTLINE);
                DrawSjisGlyph(code, x, y, TEXT_WHITE);
                x += advance;
                at += 2;
            } else {
                s32 advance;

                if (!REGION_JP) TextState.ascii = 1;
                if (toupper_table[letter] != letter) {
                    letter = toupper_table[letter];
                    TextState.large = 0;
                    SELECT_FONT_GLYPHS();
                    y = 3;
                } else {
                    TextState.large = 1;
                    SELECT_FONT_GLYPHS();
                    y = 2;
                }
                advance = GetCharacterWidth() + 1;
                DrawAsciiGlyph(letter, x, y, NAME_OUTLINE);
                DrawAsciiGlyph(letter, x, y, TEXT_WHITE);
                x += advance;
                at++;
            }
        }
    }
    CopyTextToBg(BG_TILE_ADDRESS(1, NAME_TILE), TEXT_LIGHT_GRAY);
    if (scrolls) {
        u16 tile = NAME_TILE;

        for (row = 0; row < 2; row++) {
            u16 *map = CellOf(0, row + NAME_ROW);

            for (i = 0; i < 32; i++) *map++ = tile++;
            /* the rest is on the screen to the right */
            map += (BG_MAP_HEIGHT - 1) * BG_MAP_WIDTH;
            for (i = 0; i < 32; i++) *map++ = tile++;
        }
    } else {
        u16 *map = BG_MAP_CELL(1, 0, NAME_ROW);

        for (i = 0; i < 4 * BG_MAP_WIDTH; i++) *map++ = NAME_TILE + i;
    }
    CardDetailScreen.background_x = 0;
    REG_BG1HOFS = 0;
}
