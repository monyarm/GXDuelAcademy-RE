#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/duel.h"

void SendCardToGraveyard(u32 location, u32 reason, u32 source);
void CleanupCardActions(void);
void ProcessCardActions(void);
void F_08018850(u32 location);
void F_080188AC(u32 location, u32 settings);
s32 F_08011120(u32 player);

/* Relinquished and Thousand-Eyes Restrict: takes a monster of the opponent as an Equip Card; it is destroyed if this
   card is no longer face-up on the field */
s32 EffectAbsorbMonster(struct CardEffectArgs *args) {
    u32 to_zone = ZONE_SPELL_TRAP << 10;
    s32 index = F_08011120(args->player);

    if (args->negated) return 0;
    F_08018850(args->location);
    if (!CanTargetOpponentMonster(args, args->targets[0])) return 0;
    if (index == -1) return 0;
    if (!LOCATION_CARD(args->location).face_up) {
        CleanupCardActions();
        SendCardToGraveyard(args->targets[0],
                            CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                            args->location);
        ProcessCardActions();
        return 0;
    }
    if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) != ZONE_MONSTER) {
        CleanupCardActions();
        SendCardToGraveyard(args->targets[0],
                            CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                            args->location);
        ProcessCardActions();
        return 0;
    }
    CleanupCardActions();
    SendCardToGraveyard(args->targets[0], 0, args->location);
    ProcessCardActions();
    F_080188AC(args->targets[0], CARD_MOVE_BY(args->player) | ((index & 0x3F) << 4 | to_zone) |
                                     (LOCATION_CARD(args->targets[0]).face_up & 1) << 3);
    QueueLinkCardOrZone(args->player, args->targets[0], args->location, 6);
    QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), args->targets[0]);
    QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), args->location);
    return 0;
}
