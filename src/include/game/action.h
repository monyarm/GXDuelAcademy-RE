#ifndef GAME_ACTION_H
#define GAME_ACTION_H

#include "structs/DuelCard.h"
/* The functions RunAction calls every frame for the action at the head of the queue, until they
   clear ActionQueue.running. */

#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/DuelState.h"

/* start a state of the duel screen; the action that asked for it goes on when the state has ended */
void SetDuelScreenState(DuelScreenState16 state, u32 param);

/* the states whose parameters are not one word */
void ShowCardMove(u32 card, struct CardPosition *from, struct CardPosition *to);
void StartCardAnimation(struct CardPosition *position,
                        enum CardAnimation animation);          /* DUEL_SCREEN_CARD_ANIMATION */
void ShowTokenPutDown(u32 card, struct CardPosition *position); /* DUEL_SCREEN_PUT_TOKEN */

void SetCardFlag(u32 player, u32 zone, enum CardFlag flag);
void ClearCardFlag(u32 player, u32 zone, enum CardFlag flag);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void SetCardFlagAt(u32 location, enum CardFlag flag);
void ClearCardFlagAt(u8 location, enum CardFlag flag);
void LinkCard(u32 player, u32 kind, u32 location, u32 linked);
void LinkCardOrZone(u32 player, u32 kind, u32 location, u32 linked);
void UnlinkCard(u32 location);
void RefreshAllCardStats(void);
void RecordLifePointChange(u32 player, u32 amount); /* the running LP balance at 0x02019EEC */
void DrawBothLifePoints(void);

/* a parameter pair: a word queued as two halfwords, low one first */
#define ACTION_PARAM_WORD(n) (ActionQueue.current.params[(n) + 1] << 16 | ActionQueue.current.params[n])

/* the player of the action as an index, written as a choice (ACTION_PLAYER shifts it down) */
#define ACTION_PLAYER_INDEX() (ActionQueue.current.id & ACTION_PLAYER_1 ? 1 : 0)

/* an action that runs `start` in its first frame and ends in the next one */
#define DEFINE_TWO_STEP_ACTION(name, start) \
    void name(void) {                       \
        switch (ActionQueue.step) {         \
            case 0:                         \
                start;                      \
                ActionQueue.step++;         \
                break;                      \
            default:                        \
                ActionQueue.running = 0;    \
                break;                      \
        }                                   \
    }

/* an action that only shows a state of the duel screen */
#define DEFINE_SCREEN_ACTION(name, state, param) \
    DEFINE_TWO_STEP_ACTION(name, SetDuelScreenState(state, param))

/* the player may not summon any more this turn */
#define FORBID_SUMMONS(player)                                                \
    do {                                                                      \
        QueueActionParams(PLAYER_ACTION(player, ACTION_LIMIT_SUMMONS), 7, 0); \
    } while (0)

#endif
