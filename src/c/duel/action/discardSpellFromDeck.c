#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

s32 CountEffectCandidates(u32 player, enum CardId card, u32 location);
void FusionSummonDialogue(u32 player, u32 kind, enum CardId card, u32 source);

/* what cut card 5425 does: the player picks a Spell Card of their Deck, which goes to the Graveyard */
u32 DiscardSpellFromDeck(u32 player, u32 unused, u16 source) {
    switch (DUEL_FIELD->select.action_step) {
        case 0:
            if (CountEffectCandidates(player, CARD_ORD_5425, 0) == 0) {
                QueueAction(PLAYER_ACTION(player, ACTION_SHUFFLE_DECK));
                return 1;
            }
            AskQuestion(str_select_spell_card_in_your_deck_to_discar);
            DUEL_FIELD->select.action_step++;
            return 0;
        case 1:
            FusionSummonDialogue(player, 18, CARD_ORD_5425, source);
            DUEL_FIELD->select.action_step++;
            return 0;
        default:
            QueueActionParam(ACTION_SHOW_CARD, DuelState.chosen[0].location);
            MoveCardToGraveyard(player, DuelState.chosen[0].location, LOCATION_NONE);
            QueueAction(PLAYER_ACTION(player, ACTION_SHUFFLE_DECK));
            return 1;
    }
}
