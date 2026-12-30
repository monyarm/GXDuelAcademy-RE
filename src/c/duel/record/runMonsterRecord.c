#include "global.h"
#include "game/link_duel.h"
#include "game/duel.h"
#include "structs/DuelEngine.h"
#include "structs/MonsterRecord.h"

s32 RunNormalSummon(void);
s32 FlipMonsterFaceUp(void);
s32 RunSpecialSummon(void);
s32 RunSpecialSummonAskPosition(void);
s32 RunSpecialSummonWithTributes(void);
s32 RunTokenSummon(void);
s32 RunTokenSummonAskPosition(void);
void QueueActionParams(enum Action action, u16 a, u16 b);
void PlayDuelMusic(void);
s32 QueueDuelCommandNoArgs(u16 command);

/* one frame of what MonsterRecord asks for; 0 when it is done */
s32 RunMonsterRecord(void) {
    if (MonsterRecord.active) {
        if (!MonsterRecord.from_link || !MonsterRecord.player) {
            switch (MonsterRecord.kind) {
                case MONSTER_RECORD_NORMAL_SUMMON:
                    if (!RunNormalSummon()) return 1;
                    break;
                case MONSTER_RECORD_FLIP_SUMMON:
                    if (!FlipMonsterFaceUp()) return 1;
                    break;
                case MONSTER_RECORD_SPECIAL_SUMMON_ASK_POSITION:
                    if (!RunSpecialSummonAskPosition()) return 1;
                    break;
                case MONSTER_RECORD_SPECIAL_SUMMON:
                    if (!RunSpecialSummon()) return 1;
                    break;
                case MONSTER_RECORD_SPECIAL_SUMMON_WITH_TRIBUTES:
                    if (!RunSpecialSummonWithTributes()) return 1;
                    break;
                case MONSTER_RECORD_TOKEN:
                    if (!RunTokenSummon()) return 1;
                    break;
                case MONSTER_RECORD_TOKEN_ASK_POSITION:
                    if (!RunTokenSummonAskPosition()) return 1;
                    break;
            }
        } else {
            if (!DuelEngine.monster_record_pending) return 1;
        }
        MonsterRecord.active = 0;
        QueueActionParams(ACTION_FIX_CURSOR_INFO, LOCATION_NONE, 0);
        PlayDuelMusic();
        if (MonsterRecord.from_link && !MonsterRecord.player)
            QueueDuelCommandNoArgs(DUEL_COMMAND_MONSTER_RECORD_PENDING);
    }
    return MonsterRecord.active;
}
