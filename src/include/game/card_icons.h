#ifndef GAME_CARD_ICONS_H
#define GAME_CARD_ICONS_H

#include "game/card.h"

extern const u8 icon_attribute_large_light[], icon_attribute_large_light_pal[], icon_attribute_large_trap[],
    icon_attribute_large_trap_pal[], icon_attribute_large_spell[], icon_attribute_large_spell_pal[],
    icon_spell_trap_counter[], icon_spell_trap_pal[];

/* what belongs to the attribute, or to a Spell or Trap */
#define BY_ATTRIBUTE(stats, size, spell, trap, light) \
    (CARD_STATS_RACE(stats) == TYPE_SPELL  ? spell    \
     : CARD_STATS_RACE(stats) == TYPE_TRAP ? trap     \
                                           : light + (CARD_STATS_ATTRIBUTE(stats) - 2) * size)
#define ATTRIBUTE_ICON(stats)                                                       \
    BY_ATTRIBUTE(stats, 128, icon_attribute_large_spell, icon_attribute_large_trap, \
                 icon_attribute_large_light)
#define ATTRIBUTE_ICON_PALETTE(stats)                                                      \
    BY_ATTRIBUTE(stats, 32, icon_attribute_large_spell_pal, icon_attribute_large_trap_pal, \
                 icon_attribute_large_light_pal)
/* of a Spell or Trap that is not a normal one */
#define SPELL_TRAP_ICON(stats) (icon_spell_trap_counter + (CARD_STATS_SUBTYPE(stats) - 1) * 128)

#endif
