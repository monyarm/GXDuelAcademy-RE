#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "structs/DeckStats.h"
#include "structs/Duelist.h"

void AddDuelCard(u32 player, u16 card);

/* adds cards that work against the player's deck, and the strongest Spells and Traps, to the opponent's */
void AddCounterCards(struct DeckStats *stats) {
    s32 i, count;

    if (stats->spells > 5) AddDuelCard(1, CardIdToNumber(CARD_MAGIC_JAMMER));
    if (stats->spells > 7) AddDuelCard(1, CardIdToNumber(CARD_MAGIC_JAMMER));
    if (stats->traps > 3) AddDuelCard(1, CardIdToNumber(CARD_SEVEN_TOOLS_OF_THE_BANDIT));
    if (stats->traps > 5) AddDuelCard(1, CardIdToNumber(CARD_SEVEN_TOOLS_OF_THE_BANDIT));
    if (stats->traps > 7) AddDuelCard(1, CardIdToNumber(CARD_JINZO));
    if (stats->strong_monsters > 5) {
        AddDuelCard(1, CardIdToNumber(CARD_MAN_EATER_BUG));
        AddDuelCard(1, CardIdToNumber(CARD_HANE_HANE));
        AddDuelCard(1, CardIdToNumber(CARD_PENGUIN_SOLDIER));
        AddDuelCard(1, CardIdToNumber(CARD_TRAP_HOLE));
    }
    count = 0;
    for (i = 0; i < Duelist[1].slots_used; i++) {
        u32 card = Duelist[1].cards[i].card;

        switch (card_number_to_id[card]) {
            case CARD_SWORDS_OF_REVEALING_LIGHT:
            case CARD_FAIRY_BOX:
            case CARD_NIGHTMARES_STEELCAGE:
            case CARD_BURNING_LAND:
            case CARD_DESTINY_BOARD:
            case CARD_BLIND_DESTRUCTION:
            case CARD_SPIRIT_MESSAGE_I:
            case CARD_SPIRIT_MESSAGE_N:
            case CARD_SPIRIT_MESSAGE_A:
            case CARD_SPIRIT_MESSAGE_L:
            case CARD_THE_FIRST_SARCOPHAGUS:
            case CARD_THE_SECOND_SARCOPHAGUS:
            case CARD_THE_THIRD_SARCOPHAGUS:
            case CARD_PYRAMID_OF_LIGHT:
                count++;
                break;
        }
    }
    if (count > 0) {
        if (count > 3) count = 3;
        for (; count != 0; count--) AddDuelCard(1, CardIdToNumber(CARD_MYSTICAL_SPACE_TYPHOON));
    }
    AddDuelCard(1, CardIdToNumber(CARD_DARK_HOLE));
    AddDuelCard(1, CardIdToNumber(CARD_RAIGEKI));
    AddDuelCard(1, CardIdToNumber(CARD_HARPIES_FEATHER_DUSTER));
    AddDuelCard(1, CardIdToNumber(CARD_GRACEFUL_CHARITY));
    AddDuelCard(1, CardIdToNumber(CARD_CARD_DESTRUCTION));
    AddDuelCard(1, CardIdToNumber(CARD_MONSTER_REBORN));
    AddDuelCard(1, CardIdToNumber(CARD_POT_OF_GREED));
    AddDuelCard(1, CardIdToNumber(CARD_CHANGE_OF_HEART));
    AddDuelCard(1, CardIdToNumber(CARD_MIRROR_FORCE));
    AddDuelCard(1, CardIdToNumber(CARD_HEAVY_STORM));
    AddDuelCard(1, CardIdToNumber(CARD_SNATCH_STEAL));
    AddDuelCard(1, CardIdToNumber(CARD_PREMATURE_BURIAL));
    AddDuelCard(1, CardIdToNumber(CARD_CALL_OF_THE_HAUNTED));
    AddDuelCard(1, CardIdToNumber(CARD_TORRENTIAL_TRIBUTE));
    AddDuelCard(1, CardIdToNumber(CARD_MAGIC_CYLINDER));
}
