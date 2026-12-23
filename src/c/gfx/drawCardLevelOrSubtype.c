#include "global.h"
#include "game/card.h"
#include "game/gfx.h"
#include "structs/CardStats.h"

extern const u8 ui_duel_subtype_marks[], ui_duel_subtype_marks_pal_main[], ui_system_debug_font[];
void DrawTile4bppOn8bpp(u32 position, u16 palette, const void *tile, void *canvas);

/* under the picture of a card: the mark of a Spell's or Trap's subtype, or a star for each level */
void DrawCardLevelOrSubtype(u16 card) {
    const u8 *tiles;
    s32 level, i;

    switch ((s32)CARD_STATS_RACE(card_stats[card])) {
        case TYPE_TRAP:
        case TYPE_SPELL: {
            const u8 *palette;

            level = CARD_STATS_SUBTYPE(card_stats[card]);
            if (level == 0) return;
            palette = ui_duel_subtype_marks_pal_main;
            tiles = ui_duel_subtype_marks;
            tiles += (level - 1) * 32;
            LoadDataInWordChuncks((u8 *)&PLTT + 0xC0, palette, 32);
            DrawTile4bppOn8bpp(SCREEN_POSITION(88, 21), 96, tiles, (void *)0x40E0002);
            break;
        }
        default:
            level = CARD_STATS_LEVEL(card_stats[card]);
            tiles = ui_system_debug_font + 32;
            for (i = 0; i < level; i++) {
                u32 position = (92 - i * 8) | 22 << 16;

                if (level > 9u) position = (i * 80 / level + 20) | 22 << 16;
                DrawTile4bppOn8bpp(position, 0, tiles, (void *)0x40E0002);
            }
            break;
    }
}
