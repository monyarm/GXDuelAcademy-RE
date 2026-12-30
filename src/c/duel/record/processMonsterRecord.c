#include "global.h"
#include "game/link_duel.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/DuelEngine.h"
#include "structs/Duelist.h"
#include "structs/MonsterRecord.h"
#include "structs/SysState.h"

s32 CanPlayerNormalSummon(u32 player);
s32 CanPlayerSpecialSummon(u32 player);
void QueueDuelCommand(u16 command, const void *data, u32 size);

void ProcessMonsterRecord(void) {
    switch (MonsterRecord.kind) {
        case MONSTER_RECORD_SPECIAL_SUMMON:
        case MONSTER_RECORD_SPECIAL_SUMMON_ASK_POSITION:
        case MONSTER_RECORD_SPECIAL_SUMMON_WITH_TRIBUTES:
        case MONSTER_RECORD_TOKEN:
        case MONSTER_RECORD_TOKEN_ASK_POSITION:
            if (!CanPlayerSpecialSummon(MonsterRecord.player)) return;
            Duelist[MonsterRecord.player].has_special_summoned = 1;
            break;
        case MONSTER_RECORD_NORMAL_SUMMON:
            if (MonsterRecord.face_up) {
                if (!CanPlayerNormalSummon(MonsterRecord.player)) return;
                Duelist[MonsterRecord.player].has_normal_summoned = 1;
            }
            break;
        case MONSTER_RECORD_FLIP_SUMMON:
            if (Duelist[MonsterRecord.player].summon_limits & SUMMON_LIMIT_FLIP) return;
            Duelist[MonsterRecord.player].has_normal_summoned = 1;
            break;
    }
    MonsterRecord.step = 0;
    MonsterRecord.finish_step = 0;
    MonsterRecord.unused_60_4 = 0;
    MonsterRecord.unused_60_12 = 0;
    MonsterRecord.active = 1;
    MonsterRecord.from_link = 0;
    if (LOCATION_SLOT(LOCATION_CARD(MonsterRecord.location).zone) == ZONE_GRAVEYARD)
        MonsterRecord.flags |= SUMMON_FROM_GRAVEYARD;
    if (CountCardInZones(CARD_LIGHT_OF_INTERVENTION, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP,
                         STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 1))
        MonsterRecord.face_up = 1;
    switch (MonsterRecord.kind) {
        case MONSTER_RECORD_FLIP_SUMMON:
        case MONSTER_RECORD_SPECIAL_SUMMON:
        case MONSTER_RECORD_SPECIAL_SUMMON_ASK_POSITION:
        case MONSTER_RECORD_SPECIAL_SUMMON_WITH_TRIBUTES:
            QueueActionParams(ACTION_FIX_CURSOR_INFO, MonsterRecord.location, 1);
            break;
        case MONSTER_RECORD_NORMAL_SUMMON:
            QueueActionParams(ACTION_FIX_CURSOR_INFO, LOCATION_NONE, 1);
            break;
        case MONSTER_RECORD_TOKEN:
        case MONSTER_RECORD_TOKEN_ASK_POSITION:
            break;
    }
    if (MonsterRecord.player && SysState.duel_linked) {
        MonsterRecord.from_link = 1;
        QueueDuelCommand(DUEL_COMMAND_MONSTER_RECORD, &MonsterRecord, sizeof(MonsterRecord));
        DuelEngine.monster_record_pending = 0;
    }
}
