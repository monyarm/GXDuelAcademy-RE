#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 GetFieldSpellLocation(void);

/* the id of the Field Spell in effect, or 0 */
u32 GetFieldSpell(void) {
    s32 location = GetFieldSpellLocation();

    if (location != LOCATION_NONE) return card_number_to_id[LOCATION_CARD(location).card];
    return 0;
}
