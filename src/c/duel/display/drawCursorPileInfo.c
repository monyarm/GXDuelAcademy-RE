#include "global.h"
#include "structs/TextState.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"

void ClearCursorInfo(void);
s32 GetSjisGlyphWidth(void);
s32 GetCharacterWidth(void);

/* the name of the pile under the cursor and how many cards are in it, at the bottom of the field */
void DrawCursorPileInfo(u8 player, u8 zone) {
    s32 digits = 0;
    s32 no_count = 0;
    s32 text_width;
    u8 count;
    const char *text;
    u16 width;
    u8 rest; /* of the number, to count its digits; then the sprites of a size that the text needs */

    if (!(DuelFieldState.flags & FIELD_INFO_LOADED)) {
        if (!(DuelFieldState.flags & FIELD_INFO_CLEARED)) {
            ClearCursorInfo();
            DuelFieldState.flags |= FIELD_INFO_CLEARED;
            return;
        }
        TextState.ascii = USES_ASCII_FONT();
        TextState.large = 1;
        SELECT_FONT_GLYPHS();
        switch (zone) {
            case ZONE_FUSION_DECK:
                text = str_fusion_deck_2;
                count = Duelist[player].fusion_deck_count;
                break;
            case ZONE_DECK:
                text = str_deck;
                count = Duelist[player].deck_count;
                break;
            case ZONE_GRAVEYARD:
                text = str_graveyard;
                count = Duelist[player].graveyard_count;
                break;
            case ZONE_REMOVED:
                text = str_cards_removed_from_play;
                count = Duelist[player].removed_count;
                break;
        }
        text_width = GetTextWidth(text);
        rest = count;
        if (!no_count) {
            do {
                if (!USES_ASCII_FONT()) digits += GetSjisGlyphWidth();
                else digits += GetCharacterWidth();
                rest /= 10;
            } while (rest);
        }
        width = text_width + digits + !REGION_JP;
        InitTextCanvas(width / 8 + 1, 2);
        DrawText(1, 1, TEXT_OUTLINE | TEXT_BLUE, text);
        DrawText(1, 1, TEXT_DARK_GRAY, text);
        if (!no_count) {
            if (!USES_ASCII_FONT()) {
                s32 x;

                digits -= GetSjisGlyphWidth();
                digits++;
                x = text_width + digits;
                DrawSjisNumber(x, 1, TEXT_OUTLINE | TEXT_BLUE, count);
                DrawSjisNumber(x, 1, TEXT_LIGHT_GRAY, count);
            } else {
                s32 x;

                digits -= GetCharacterWidth();
                digits++;
                x = text_width + digits;
                DrawAsciiNumber(x, 1, TEXT_OUTLINE | TEXT_BLUE, count);
                DrawAsciiNumber(x, 1, TEXT_LIGHT_GRAY, count);
            }
        }
        CopyTextToObj(OBJ_TILE_ADDRESS(0x140), 0);
        DuelFieldState.info_width = width;
        DuelFieldState.flags |= FIELD_INFO_LOADED;
        DuelFieldState.flags &= ~FIELD_INFO_CLEARED;
    } else {
        u16 width = DuelFieldState.info_width;
        u8 x = 232 - width;
        u16 tile = 320;
        s32 i;

        rest = width / 32;
        if (rest) {
            for (i = 0; i < rest; i++) {
                AddOamEntry(POSITION(x, 145), OBJ_32x16, OBJ_TILE(tile, 0, 4));
                x += 32;
                tile += 4;
            }
        }
        if (width >= rest * 32) {
            width -= rest * 32;
            rest = width / 16;
            if (rest) {
                for (i = 0; i < rest; i++) {
                    AddOamEntry(POSITION(x, 145), OBJ_16x16, OBJ_TILE(tile, 0, 4));
                    x += 16;
                    tile += 2;
                }
            }
            if (width >= rest * 16) {
                width -= rest * 16;
                rest = width / 8;
                if (width % 8) rest++;
                if (rest) {
                    for (i = 0; i < rest; i++) {
                        AddOamEntry(POSITION(x, 145), OBJ_8x16, OBJ_TILE(tile, 0, 4));
                        x += 8;
                        tile++;
                    }
                }
            }
        }
    }
}
