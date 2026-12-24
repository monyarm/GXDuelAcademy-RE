#include "global.h"
#include "card_ids.h"
#include "structs/Duelist.h"
#include "structs/SysState.h"
#include "game/card.h"
#include "game/duel.h"

struct Link
{
    u16 unk_0_0:1;
    u16 location:8;
    u16 unk_0_9:7;
    u8 unk_2[22];
};

/* in a link duel: 0 for a chain link whose card negates or counters another (or has no card), else 1 */
s32 IsNoCounterCard(struct Link *link) {
    if (!SysState.unk_208_3) return 0;
    if (!link->unk_0_0) return 0;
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
