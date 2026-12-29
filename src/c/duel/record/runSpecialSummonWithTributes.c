#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelCard.h"
#include "structs/MonsterRecord.h"

void ActionMoveCard(u32 location, u32 settings);
void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void CheckExodiaNecross(void);
s32 FinishSummon(u32 player, u32 location, u32 kind, u32 flags);
void QueueActionParams(enum Action action, u16 a, u16 b);
void TriggerCardEffectEvent(u32 player, u16 event, u32 cards);

s32 RunSpecialSummonWithTributes(void) {
    struct CardEffectArgs unused;
    u32 player = MonsterRecord.player;
    u32 tributes = MonsterRecord.tributes;
    u8 first = tributes;
    u8 second = HIGH_BYTE((u16)tributes);
    u8 third = HIGH_HALF(tributes);

    switch (MonsterRecord.step) {
        case 0:
            CleanupCardActions();
            if (first != LOCATION_NONE)
                SendCardToGraveyard(first, CARD_MOVE_TRIBUTED | CARD_DESTINATION_GRAVEYARD, LOCATION_NONE);
            if (second != LOCATION_NONE)
                SendCardToGraveyard(second, CARD_MOVE_TRIBUTED | CARD_DESTINATION_GRAVEYARD, LOCATION_NONE);
            if (third != LOCATION_NONE)
                SendCardToGraveyard(third, CARD_MOVE_TRIBUTED | CARD_DESTINATION_GRAVEYARD, LOCATION_NONE);
            ProcessCardActions();
            ActionMoveCard(MonsterRecord.location,
                           CARD_PLACE(player, ZONE_MONSTER, MonsterRecord.zone, MonsterRecord.face_up,
                                      MonsterRecord.defense_position));
            QueueActionParams(PLAYER_ACTION(player, ACTION_SET_CARD_FLAG), MonsterRecord.location,
                              CARD_FLAG_POSITION_FIXED);
            MonsterRecord.step++;
            return 0;
        case 1:
            CheckExodiaNecross();
            MonsterRecord.step++;
            return 0;
        case 2:
            if (!MonsterRecord.face_up) {
                TriggerCardEffectEvent(0, CARD_EFFECT_EVENT_MONSTER_SET, MonsterRecord.location);
                MonsterRecord.step = 10;
                return 0;
            }
            QueueActionParams(ACTION_SHOW_SUMMONED_MONSTER, MonsterRecord.location, 1);
            MonsterRecord.finish_step = 0;
            MonsterRecord.step++;
            return 0;
        case 3:
            if (!FinishSummon(player, MonsterRecord.location, MonsterRecord.kind, MonsterRecord.flags))
                return 0;
            MonsterRecord.finish_step = 0;
            MonsterRecord.step++;
            return 0;
    }
    return 1;
}
