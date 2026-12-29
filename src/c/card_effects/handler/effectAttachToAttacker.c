#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectAttachToAttacker(struct CardEffectArgs *args)
{
    u16 attached = LOCATION_CARD(args->location).link_target;
    if (!args->negated && attached != LOCATION_NONE &&
        LOCATION_SLOT(LOCATION_CARD(attached).zone) == ZONE_MONSTER && LOCATION_CARD(attached).face_up) {
        switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
            case CARD_BLAST_SPHERE:
                CleanupCardActions();
                SendCardToGraveyard(attached, CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                    args->location);
                ProcessCardActions();
                InflictDamage(OPPONENT(args->player), LOCATION_CARD(attached).atk);
                break;
            case CARD_KISEITAI:
                GainLifePoints(args->player, HalfRoundedUp(LOCATION_CARD(attached).atk));
                break;
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
