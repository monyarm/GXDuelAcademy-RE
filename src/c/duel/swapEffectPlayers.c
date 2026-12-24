#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

u16 SwapLocationPlayers(u16 locations);

/* turns the players of an effect round, for the other side of a link duel */
void SwapEffectPlayers(struct CardEffectArgs *args) {
    s32 i;

    args->player = 1 - args->player;
    args->location = LOCATION_WITH_PLAYER(args->location, (1 - LOCATION_PLAYER(args->location)) & 1);
    switch (args->event) {
        case CARD_EFFECT_EVENT_SUMMONED:
        case CARD_EFFECT_EVENT_FLIP_SUMMONED:
        case CARD_EFFECT_EVENT_SPECIAL_SUMMONED:
        case CARD_EFFECT_EVENT_MONSTER_SET:
        case CARD_EFFECT_EVENT_SPELL_TRAP_SET:
        case CARD_EFFECT_EVENT_POSITION_CHANGED:
        case CARD_EFFECT_EVENT_EQUIPPED:
        case CARD_EFFECT_EVENT_ATTACK_DECLARED:
        case CARD_EFFECT_EVENT_BEFORE_DAMAGE_CALCULATION:
        case 18:
        case CARD_EFFECT_EVENT_DAMAGE_STEP:
            args->unk_4 = LOCATION_WITH_PLAYER(args->unk_4, LOCATION_PLAYER(args->unk_4) ^ 1);
            args->unk_6 = LOCATION_WITH_PLAYER(args->unk_6, LOCATION_PLAYER(args->unk_6) ^ 1);
            break;
        case CARD_EFFECT_EVENT_DESTROYED:
        case CARD_EFFECT_EVENT_DESTROYED_IN_BATTLE:
        case CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD:
            args->unk_4 = SwapLocationPlayers(args->unk_4);
            args->unk_6 = SwapLocationPlayers(args->unk_6);
            break;
        case CARD_EFFECT_EVENT_DAMAGE:
            args->unk_6 = 1 - (args->unk_6 & 1);
            break;
        case CARD_EFFECT_EVENT_BATTLE_DAMAGE: {
            u8 first = args->unk_6;
            u8 second = args->unk_6 >> 8;

            first = LOCATION_WITH_PLAYER(first, LOCATION_PLAYER(first) ^ 1);
            second = LOCATION_WITH_PLAYER(second, LOCATION_PLAYER(second) ^ 1);
            args->unk_6 = second << 8 | first;
            break;
        }
    }
    for (i = 0; i < args->target_count; i++)
        args->targets[i] =
            LOCATION_WITH_PLAYER(args->targets[i], (1 - LOCATION_PLAYER(args->targets[i])) & 1);
}
