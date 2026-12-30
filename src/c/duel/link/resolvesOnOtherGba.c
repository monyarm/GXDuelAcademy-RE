#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/SysState.h"
#include "game/card.h"
#include "game/duel.h"

/* In a link duel the opponent's chain links are resolved on their GBA, which has the choices to make (command
   DUEL_COMMAND_RESOLVE_EFFECT sends them there), but for cards that only negate or counter something. */
s32 ResolvesOnOtherGba(struct CardEffectArgs *link) {
    if (!SysState.duel_linked) return 0;
    if (!link->player) return 0;
    switch (card_number_to_id[LOCATION_CARD(link->location).card]) {
        case CARD_JINZO:
        case CARD_NEGATE_ATTACK:
        case CARD_WHITE_HOLE:
        case CARD_CALL_OF_THE_GRAVE:
        case CARD_ANTI_RAIGEKI:
        case CARD_MAGIC_JAMMER:
        case CARD_SEVEN_TOOLS_OF_THE_BANDIT:
        case CARD_ROYAL_DECREE:
        case CARD_THE_UNHAPPY_MAIDEN:
        case CARD_GRYPHON_WING:
        case CARD_IMPERIAL_ORDER:
        case CARD_MARYOKUTAI:
        case CARD_ROYAL_COMMAND:
        case CARD_ORD_5263:
        case CARD_ORD_5269:
        case CARD_ORD_5441:
        case CARD_ORD_5543:
        case CARD_SPELL_CANCELLER:
        case CARD_THUNDER_OF_RULER:
        case CARD_DARK_PALADIN:
        case CARD_JAR_ROBBER:
        case CARD_ANTI_SPELL:
        case CARD_TRAP_JAMMER:
        case CARD_ARMOR_BREAK:
        case CARD_A_TEAM_TRAP_DISPOSAL_UNIT:
        case CARD_DIVINE_WRATH:
        case CARD_SPELL_STOPPING_STATUTE:
        case CARD_ROYAL_SURRENDER:
            return 0;
    }
    return 1;
}
