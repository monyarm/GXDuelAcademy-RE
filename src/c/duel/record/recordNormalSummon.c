#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/MonsterRecord.h"

s32 GetToonClass(u16 card);
s32 FindCardInZones(enum CardId card, s32 exclude, u32 players, enum ZoneMask zones,
                    enum CardStateMask states, s32 flags, u8 *location);
void PayLifePoints(u32 player, u32 amount);
void PayForChainEnergy(u32 player);
void ProcessMonsterRecord(void);

void RecordNormalSummon(u32 player, s32 location, u32 tributes, u16 face_up) {
    u8 cut_4851 = LOCATION_NONE;
    u32 from;

    MonsterRecord.location = location;
    MonsterRecord.card = LOCATION_CARD(location).card;
    MonsterRecord.player = player;
    from = LOCATION_CARD(location).zone_index;
    MonsterRecord.zone_index = from;
    if (tributes == NO_TRIBUTES) {
        u32 zone = FindFreeMonsterZone(player, 0);

        MonsterRecord.zone = PLACE_ZONE(zone);
        MonsterRecord.zone_player = LOCATION_U8_PLAYER(zone) % 2;
    } else {
        /* the zone of the first tribute */
        u16 tribute = (u8)tributes;
        u32 side = LOCATION_PLAYER(tribute);
        u32 zone = Duelist[side].cards[LOCATION_SLOT(tribute)].zone_index;

        MonsterRecord.zone = PLACE_ZONE(zone);
        MonsterRecord.zone_player = LOCATION_U8_PLAYER(zone) % 2;
    }
    MonsterRecord.tributes = tributes;
    if (face_up) {
        MonsterRecord.face_up = 1;
        MonsterRecord.defense_position = 0;
    } else {
        MonsterRecord.face_up = 0;
        MonsterRecord.defense_position = 1;
    }
    MonsterRecord.kind = MONSTER_RECORD_NORMAL_SUMMON;
    MonsterRecord.flags = SUMMON_NORMAL;
    switch (GetToonClass(MonsterRecord.card)) {
        case 1:
        case 2:
            MonsterRecord.flags |= SUMMON_PROPER;
            MonsterRecord.face_up = 1;
            break;
        default:
            if (Duelist[player].normal_summon_used) {
                /* once more for 500 Life Points while the opponent has cut card 4851 */
                if (Duelist[player].life_points <= 500u) return;
                if (!FindCardInZones(CARD_ORD_4851, LOCATION_NONE, (u16)PLAYER_MASK(OPPONENT(player)),
                                     ZONE_MASK_MONSTER | ZONE_MASK_SPELL_TRAP | ZONE_MASK_FIELD,
                                     STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE | STATE_IN_EFFECT, 0,
                                     &cut_4851))
                    return;
                if (cut_4851 != LOCATION_NONE) {
                    QueueActionParams(PLAYER_ACTION(player, ACTION_HIGHLIGHT_CARD), cut_4851, 1);
                    PayLifePoints(player, 500);
                }
            } else {
                Duelist[player].normal_summon_used = 1;
            }
            break;
    }
    PayForChainEnergy(player);
    ProcessMonsterRecord();
}
