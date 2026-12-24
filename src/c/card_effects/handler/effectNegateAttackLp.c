#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"

void F_080666B8(u32 location);
void GainLifePoints(u32 player, u32 amount);

/* negates the attack of the opponent's monster; Magic Cylinder deals its ATK as damage, Draining Shield gives it as
   Life Points */
s32 EffectNegateAttackLp(struct CardEffectArgs *args) {
    if (LOCATION_SLOT(LOCATION_CARD(args->unk_4).zone) != ZONE_MONSTER ||
        LOCATION_PLAYER(LOCATION_CARD(args->unk_4).zone) != OPPONENT(args->player))
        return 0;
    if (!LOCATION_CARD(args->unk_4).face_up) return 0;
    F_080666B8(args->unk_4);
    QueueActionParams(PLAYER_ACTION(args->player, ACTION_NEGATE_ATTACK), args->unk_4, 0);
    switch (card_number_to_id[LOCATION_CARD(args->unk_4).card]) {
        case CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING:
        case CARD_ELEMENT_DRAGON:
            QueueActionParams(PLAYER_ACTION(args->player, ACTION_CLEAR_CARD_FLAG), args->unk_4,
                              CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
    }
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_MAGIC_CYLINDER:
            InflictDamage(OPPONENT(args->player), LOCATION_CARD(args->unk_4).atk);
            break;
        case CARD_DRAINING_SHIELD:
            GainLifePoints(args->player, LOCATION_CARD(args->unk_4).atk);
            break;
    }
    return 0;
}
