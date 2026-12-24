#include "global.h"
#include "game/duel.h"
#include "structs/DuelEngine.h"
#include "structs/MonsterRecord.h"

s32 F_0806EF38(void);
s32 FlipMonsterFaceUp(void);
s32 RunMonsterRecordSummon(void);
s32 F_08071180(void);
s32 F_0806F530(void);
s32 F_0806F6AC(void);
s32 F_08071518(void);
void QueueActionParams(u16 action, u16 a, u16 b);
void PlayDuelMusic(void);
s32 QueueDuelCommandNoArgs(u16 command);

/* one frame of what MonsterRecord asks for; 0 when it is done */
s32 RunMonsterRecord(void) {
    if (MonsterRecord.active) {
        if (!MonsterRecord.unk_5E_1 || !MonsterRecord.player) {
            switch (MonsterRecord.kind) {
                case 1:
                    if (!F_0806EF38()) return 1;
                    break;
                case MONSTER_RECORD_FLIP_SUMMON:
                    if (!FlipMonsterFaceUp()) return 1;
                    break;
                case 4:
                    if (!F_08071180()) return 1;
                    break;
                case MONSTER_RECORD_SPECIAL_SUMMON:
                    if (!RunMonsterRecordSummon()) return 1;
                    break;
                case 5:
                    if (!F_0806F530()) return 1;
                    break;
                case 7:
                    if (!F_0806F6AC()) return 1;
                    break;
                case 8:
                    if (!F_08071518()) return 1;
                    break;
            }
        } else {
            if (!DuelEngine.unk_350_0) return 1;
        }
        MonsterRecord.active = 0;
        QueueActionParams(8, 255, 0);
        PlayDuelMusic();
        if (MonsterRecord.unk_5E_1 && !MonsterRecord.player) QueueDuelCommandNoArgs(0xF05B);
    }
    return MonsterRecord.active;
}
