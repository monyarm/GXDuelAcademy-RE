#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "structs/MonsterRecord.h"

void ActionMoveCard(u32 location, u32 settings);
void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void TriggerZolgaEffect(s32 location);
void CheckExodiaNecross(void);
s32 FinishSummon(u32 player, u32 location, u32 kind, u32 flags);
void TriggerCardEffectEvent(u32 player, u16 event, u32 cards);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards);
s32 FindCardInZones(enum CardId card, s32 exclude, u32 players, enum ZoneMask zones,
                    enum CardStateMask states, s32 flags, u8 *location);
void QueueHighlightCard(u32 player, u32 location);
s32 DrawCards(u32 player, u32 count);
void GainFromSolemnWishes(s32 player);

static inline void SendTribute(u8 location, u32 race) {
    u16 tribute = location;
    s32 cut_5306, fiend;

    SendCardToGraveyard(location, CARD_MOVE_TRIBUTED | CARD_DESTINATION_GRAVEYARD, LOCATION_NONE);
    TriggerZolgaEffect(location);
    cut_5306 = 0;
    if (card_number_to_id[LOCATION_CARD(tribute).card] == CARD_ORD_5306) cut_5306 = 1;
    fiend = 0;
    if (race == TYPE_FIEND) fiend = 1;
    cut_5306 &= fiend;
    if (cut_5306)
        TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(MonsterRecord.player,
                                                        CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD, ORIGIN_GRAVEYARD,
                                                        location),
                                         0);
}

s32 RunNormalSummon(void) {
    struct CardEffectArgs unused;
    u8 found;
    s32 count;
    u32 player = MonsterRecord.player;
    u32 tributes = MonsterRecord.tributes;
    u8 first = tributes;
    u8 second = HIGH_BYTE((u16)tributes);
    u8 third = HIGH_HALF(tributes);
    Type32 race = CARD_STATS_RACE(card_stats[LOCATION_CARD(MonsterRecord.location).card]);

    switch (MonsterRecord.step) {
        case 0:
            CleanupCardActions();
            if (first != LOCATION_NONE) SendTribute(first, race);
            if (second != LOCATION_NONE) SendTribute(second, race);
            if (third != LOCATION_NONE) SendTribute(third, race);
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
                TriggerCardEffectEvent(player, CARD_EFFECT_EVENT_MONSTER_SET, MonsterRecord.location);
                MonsterRecord.step = 10;
                return 0;
            }
            if (first != LOCATION_NONE && second != LOCATION_NONE) {
                count = FindCardInZones(CARD_PRECIOUS_CARDS_FROM_BEYOND, LOCATION_NONE, PLAYER_MASK_BOTH,
                                        ZONE_MASK_SPELL_TRAP, STATE_FACE_UP | STATE_ATTACK | STATE_IN_EFFECT,
                                        0, &found);
                if (count > 0) {
                    QueueHighlightCard(MonsterRecord.player, found);
                    if (DrawCards(MonsterRecord.player, count * 2))
                        GainFromSolemnWishes(MonsterRecord.player);
                }
            }
            MonsterRecord.step++;
            return 0;
        case 3:
            QueueActionParams(ACTION_SHOW_SUMMONED_MONSTER, MonsterRecord.location, 1);
            MonsterRecord.step++;
            MonsterRecord.finish_step = 0;
            return 0;
        case 4:
            if (!FinishSummon(MonsterRecord.player, MonsterRecord.location, MonsterRecord.kind,
                              MonsterRecord.flags))
                return 0;
            MonsterRecord.finish_step = 0;
            MonsterRecord.step++;
            return 0;
    }
    return 1;
}
