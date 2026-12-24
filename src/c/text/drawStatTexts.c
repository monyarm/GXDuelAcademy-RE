#include "global.h"
#include "structs/CardStatText.h"

extern const u8 stat_font[][8];
void DrawDebugGlyph(const u8 *glyph, u32 x, u32 y, u32 color);
s32 StringLength(const char *text);

/* draws ATK/ and DEF/ with the texts a card has in place of the numbers ("?", "X000") */
void DrawStatTexts(u32 record) {
    const char *text;
    s32 length, i;

    DrawDebugGlyph(stat_font[10], 26, 1, 8);
    DrawDebugGlyph(stat_font[11], 34, 1, 8);
    DrawDebugGlyph(stat_font[12], 64, 1, 8);
    DrawDebugGlyph(stat_font[13], 72, 1, 8);
    length = StringLength(card_stat_text[record].atk);
    text = card_stat_text[record].atk;
    text += length - 1;
    for (i = 0; i < length; i++) {
        s32 glyph;

        switch (*text) {
            default:
                glyph = (*text - '0') % 10;
                break;
            case '?':
                glyph = 14;
                break;
            case 'X':
                glyph = 15;
                break;
        }
        DrawDebugGlyph(stat_font[glyph], 54 - i * 4, 1, 8);
        text--;
    }
    length = StringLength(card_stat_text[record].def);
    text = card_stat_text[record].def;
    text += length - 1;
    text += length - 1; /* twice: only right for a text of one character, "?" */
    for (i = 0; i < length; i++) {
        s32 glyph;

        switch (*text) {
            default:
                glyph = (*text - '0') % 10;
                break;
            case '?':
                glyph = 14;
                break;
            case 'X':
                glyph = 15;
                break;
        }
        DrawDebugGlyph(stat_font[glyph], 92 - i * 4, 1, 8);
        text--;
    }
}
