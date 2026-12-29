#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(s32 location, CardDestination16 destination, u16 by);
void DestroyCard(u32 player, u32 location, u16 by);
void QueueLinkCardOrZone(u32 player, u32 card, u32 target, enum CardLink kind);
void QueueActionParam(u16 action, u16 param);
void GainLifePoints(s32 player, s32 points);

#define ATTACKER Duelist[side].cards[LOCATION_SLOT(attacker)]
/* the opponent's monster is still there and face-up */
#define ATTACKER_REMAINS() (zone == ZONE_MONSTER && controller == OPPONENT(args->player) && face_up)
/* sends all monsters of the opponent in the position `condition` names there */
#define DESTROY_ALL(condition, destination)                                                           \
    CleanupCardActions();                                                                             \
    for (i = 0; i < 5; i++) {                                                                         \
        s32 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];                           \
        if (location != LOCATION_NONE && condition LOCATION_CARD(location).defense_position)          \
            SendCardToGraveyard(location,                                                             \
                                CARD_MOVE_BY(args->player & 1) | CARD_MOVE_DESTROYED | (destination), \
                                args->location);                                                      \
    }                                                                                                 \
    ProcessCardActions()

s32 EffectOnAttackDeclared(struct CardEffectArgs *args) {
    s32 i;
    s32 attacker = args->event_value;
    s32 side = LOCATION_PLAYER(attacker);
    s32 controller = LOCATION_PLAYER(ATTACKER.zone);
    s32 zone = PLACE_ZONE(ATTACKER.zone);
    s32 face_up = ATTACKER.face_up;

    if (!args->negated) {
        switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
            case CARD_MIRROR_FORCE:
                DESTROY_ALL(!, CARD_DESTINATION_GRAVEYARD);
                return 0;
            case CARD_ENCHANTED_JAVELIN:
                if (ATTACKER_REMAINS()) GainLifePoints(args->player, ATTACKER.atk);
                return 0;
            case CARD_MASK_OF_WEAKNESS:
                if (ATTACKER_REMAINS()) {
                    QueueLinkCardOrZone(args->player, args->location, attacker, CARD_LINK_THIS_TURN);
                    QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_CARD_STATS),
                                     args->event_value);
                }
                return 0;
            case CARD_SAKURETSU_ARMOR:
                if (ATTACKER_REMAINS()) DestroyCard(args->player, attacker, args->location);
                return 0;
            case CARD_DARK_MIRROR_FORCE:
                DESTROY_ALL(, CARD_DESTINATION_REMOVED);
                return 0;
        }
    }
    return 0;
}
