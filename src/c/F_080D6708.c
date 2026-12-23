#include "global.h"
#include "structs/TextState.h"
#include "game/card.h"

extern const u8 icon_attribute_small_spell_pal[], icon_attribute_small_spell[];
extern const u8 icon_attribute_small_trap_pal[], icon_attribute_small_trap[];
extern const u8 icon_attribute_small_light_pal[],
    icon_attribute_small_light[]; /* the first of the attributes */

void DrawIconOn8bpp(u32 position, u32, u32, const void *tiles, const void *palette);

/* the attribute icon of a card, or that of Spells or Traps */
void F_080D6708(u16 card) {
    const u8 *palette, *tiles;
    u32 stats = card_stats[card];

    switch (CARD_STATS_RACE(stats)) {
        case 22:
            palette = icon_attribute_small_spell_pal;
            tiles = icon_attribute_small_spell;
            break;
        case 21:
            palette = icon_attribute_small_trap_pal;
            tiles = icon_attribute_small_trap;
            break;
        default: {
            u32 attribute = stats >> 29;

            palette = icon_attribute_small_light_pal;
            tiles = icon_attribute_small_light;
            attribute--;
            palette += attribute * 32;
            tiles += attribute * 128;
            break;
        }
    }
    DrawIconOn8bpp(0x60056, 0x40E0002, 80, tiles, palette);
}
