#include "global.h"
#include "game/link_duel.h"
#include "game/duel.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/DuelEngine.h"

void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
s32 RunAction(void);
void PlayDuelMusic(void);
void QueueDuelCommandOneArg(u16 command, u16 value);

/* from the other side of a link duel; 0 when it is done */
s32 RunReceivedAction(void) {
    switch (DuelEngine.action_step) {
        case 0:
            LoadDataInWordChuncks(&ActionQueue.current, &DuelEngine.action, sizeof(ActionQueue.current));
            ActionQueue.running = 1;
            ActionQueue.step = 0;
            ActionQueue.unused_90F_5 = 0;
            DuelEngine.action_step++;
            return 1;
        case 1:
            RunAction();
            if (ActionQueue.running < 0) return 1;
            DuelEngine.action_step++;
            return 1;
        default:
            switch (ACTION_ID()) {
                case ACTION_BEGIN_TURN:
                case ACTION_GAIN_LP:
                case ACTION_DAMAGE:
                case ACTION_PAY_LP:
                    PlayDuelMusic();
                    break;
            }
            QueueDuelCommandOneArg(DUEL_COMMAND_ACTION_DONE, DuelEngine.action.id);
            DuelEngine.received_action_pending = 0;
            return 0;
    }
}
