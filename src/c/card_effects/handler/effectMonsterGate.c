#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "card_predicates/is_spirit_monster_cases.inc"
#include "game/duel.h"

u32 CannotBeSpecialSummoned(u32 card);
u32 CanBeSpecialSummonedByEffect(u32 player, u32 location);
void AddEffectTarget(struct CardEffectArgs *args, u32 target);
void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void CleanupCardActions(void);
void ProcessCardActions(void);
void QueueShowCardToGraveyard(u32 player, u32 location);
s32 CanPlayerSpecialSummon(u32 player);
s32 CountEmptyFieldSlots(u32 player);

/* turns cards of the Deck over until one is a monster that can be Normal Summoned, Special Summons it and sends the
   others to the Graveyard */
enum EffectHandlerStep EffectMonsterGate(struct CardEffectArgs *args)
{
    s32 i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            args->target_count = 0;
            for (i = 0; i < Duelist[args->player].deck_count; i++) {
                u32 location = Duelist[args->player].deck[i];
                if (!CannotBeSpecialSummoned(LOCATION_U8_CARD(location).card) &&
                    !IsSpiritMonster(LOCATION_U8_CARD(location).card) &&
                    CanBeSpecialSummonedByEffect(args->player, location)) {
                    AddEffectTarget(args, location);
                    return 127;
                }
            }
            QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            return EFFECT_HANDLER_STEP_DONE;
        case 127:
            CleanupCardActions();
            for (i = 0; Duelist[args->player].deck[i] != args->targets[0]; i++) {
                u32 location = Duelist[args->player].deck[i];
                QueueShowCardToGraveyard(args->player, location);
                SendCardToGraveyard(location, CARD_DESTINATION_GRAVEYARD, args->location);
            }
            switch (card_number_to_id[LOCATION_CARD(args->targets[0]).card]) {
                IS_SPIRIT_MONSTER_CASES
                QueueShowCardToGraveyard(args->player, args->targets[0]);
                SendCardToGraveyard(args->targets[0], CARD_DESTINATION_GRAVEYARD, args->location);
                ProcessCardActions();
                return EFFECT_HANDLER_STEP_DONE;
            }
            if (!CanPlayerSpecialSummon(args->player)) {
                QueueShowCardToGraveyard(args->player, args->targets[0]);
                SendCardToGraveyard(args->targets[0], CARD_DESTINATION_GRAVEYARD, args->location);
                ProcessCardActions();
                return EFFECT_HANDLER_STEP_DONE;
            }
            if (!CountEmptyFieldSlots(args->player)) {
                QueueShowCardToGraveyard(args->player, args->targets[0]);
                SendCardToGraveyard(args->targets[0], CARD_DESTINATION_GRAVEYARD, args->location);
                ProcessCardActions();
                return EFFECT_HANDLER_STEP_DONE;
            }
            ProcessCardActions();
            RecordSpecialSummonAskPosition(args->player, args->targets[0], 1, 0);
            return 10;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
