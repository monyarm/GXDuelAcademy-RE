#include "global.h"
#include "game/link_duel.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
s32 QueueDuelCommand(u16 command, const void *data, u32 size);
s32 QueueDuelCommandNoArgs(u16 command);
s32 RunAction(void);
void FadeOutMusic(void);
void PlayDuelMusic(void);

#define LINK_TIMEOUT (16 * 60) /* frames */

/* one frame of the first queued action; returns 0 when none is left or the link is lost */
s32 RunActionQueue(void) {
    s32 i;

    switch (DUEL_FIELD->select.action_queue_step) {
        case 0:
            if (!ActionQueue.count) return 0;
            LoadDataInWordChuncks(&ActionQueue.current, &ActionQueue.queue[0], sizeof(ActionQueue.current));
            ActionQueue.current_length = ActionQueue.lengths[0];
            ActionQueue.count--;
            for (i = 0; i < ActionQueue.count; i++) {
                LoadDataInWordChuncks(&ActionQueue.queue[i], &ActionQueue.queue[i + 1],
                                      sizeof(ActionQueue.queue[0]));
                ActionQueue.lengths[i] = ActionQueue.lengths[i + 1];
            }
            DuelEngine.action_done = 1;
            ActionQueue.running = 1;
            if (SysState.duel_linked) {
                QueueDuelCommand(DUEL_COMMAND_ACTION, &ActionQueue.current, ActionQueue.current_length * 2);
                DuelEngine.action_done = 0;
                DuelEngine.unused_200 = 0;
                DuelEngine.wait_frames = 0;
            }
            ActionQueue.step = 0;
            ActionQueue.unused_90F_5 = 0;
            DUEL_FIELD->select.action_queue_step++;
        case 1:
            RunAction();
            i = ActionQueue.running;
            if (i) return 1;
            DUEL_FIELD->select.action_queue_step++;
        case 2:
            if (DuelEngine.received_action_pending) return 0;
            /* the other player's game has to be done with it too */
            if (SysState.duel_linked && !DuelEngine.action_done) {
                DuelEngine.wait_frames++;
                if (DuelEngine.wait_frames < LINK_TIMEOUT) return 1;
                DuelEngine.wait_frames = 0;
                QueueDuelCommandNoArgs(DUEL_COMMAND_LINK_LOST);
                FadeOutMusic();
                DUEL_FIELD->select.link_lost = 1;
                return 0;
            }
            DuelEngine.wait_frames = 0;
            switch (ACTION_ID()) {
                case ACTION_START_DUEL:
                case ACTION_GAIN_LP:
                case ACTION_DAMAGE:
                case ACTION_PAY_LP:
                    PlayDuelMusic();
                    break;
            }
            if (ActionQueue.count == 0) return 0;
            DUEL_FIELD->select.action_queue_step = 0;
            return 1;
    }
    return 0;
}
