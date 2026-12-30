#ifndef DUEL_ENGINE_H
#define DUEL_ENGINE_H

#include "structs/EffectContext.h"

#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"

/* what the two sides of a link duel send each other */
struct DuelPacket
{
    u16 command;
    u16 arg;
    u16 data[126];
};

/* the commands that carry the result of a choice made before the duel, one per DuelEngine.option_results */
#define DUEL_OPTION_COMMAND     0xEC00
#define DUEL_OPTION_COUNT       20
#define IS_DUEL_OPTION(command) ((u16)((command) - DUEL_OPTION_COMMAND) < DUEL_OPTION_COUNT)

struct DuelEngine
{
    u16 received[256]; /* the packet the other side sent last: command and arguments */
    u16 unused_200;
    u16 wait_frames; /* spent waiting for the other side, which is given up after 959 */
    struct DuelPacket packet;
    u16 option_results[DUEL_OPTION_COUNT];
    u8 unused_32C[0x18];
    u16 action_frames:8; /* waited for the other side's action to end */
    u32 idle_frames
        :12; /* without a command: a sign of life goes out every 5, the link is given up after 900 */
    u32 unused_344_20:12;
    u32 options_set; /* a bit per option_results entry */
    u32 unused_34C_0:1;
    u32 other_side_ready:1;   /* SetUpLinkDuel then sends the monster zones */
    u8 command_in_progress:1; /* a command is being dispatched */
    u32 unused_34C_3:2;
    u32 side_deck_opened:1; /* by the other side: its editor before the next duel of a match */
    u32 side_deck_done:1;
    u32 unused_34C_7:1;
    /* the other side has the pile sent last (SendPlayerDeck, ..) */
    u32 unused_34D_0:4;
    u32 monsters_delivered:1;
    u32 hand_delivered:1;
    u32 deck_delivered:1;
    u32 graveyard_delivered:1;
    u32 fusion_deck_delivered:1;
    u32 removed_delivered:1;
    u32 received_monster_zones:1; /* SetUpLinkDuel waits for them */
    u32 received_hand:1;          /* never read, as are the next ones */
    u32 received_deck:1;
    u32 received_graveyard:1;
    u32 received_fusion_or_removed:1;
    u32 unused_34E_7:1;
    u32 saved_deck_received:1; /* never read */
    u32 opponent_turn_finished:1;
    u32 duel_result_received:1;
    u32 unused_34F_3:1;
    u32 end_duel_received:1;
    u32 stats_refresh_requested:1;
    u32 stats_refresh_acknowledged:1;
    u32 unused_34F_7:1;
    u32 monster_record_pending:1;
    u32 received_action_pending:1;
    u32 action_done:1;          /* the other GBA finished the action sent to it */
    u32 chain_response_asked:1; /* by the other GBA, as are the next ones */
    u32 response_done:1;        /* the other GBA answered the response */
    u32 unused_350_5:3;
    u32 target_request_answered:1; /* the other GBA answered the target select request */
    u32 select_target_asked:1;
    u32 select_target_done:1; /* the effect target selection is ready */
    u32 cost_asked:1;
    u32 cost_done:1; /* the cost result came back */
    u32 handler_asked:1;
    u32 handler_done:1;       /* the effect handler of the resolving link, on either GBA */
    u32 chain_hide_pending:1; /* the chain has hidden and DUEL_COMMAND_CHAIN_SHOWN must be sent */
    u32 chain_shown:1;        /* by the other GBA */
    u32 unused_352_1:7;
    u8 unused_353;
    struct CardChain chain; /* the chain the other GBA built */
    u32 question_asked:1;
    u32 question_answered:1; /* the other GBA answered the question */
    u32 unused_598_2:14;
    u16 question_step; /* PromptEffectQuestion */
    u16 question_card;
    u16 question_extra_1; /* of the question, sent back with the answer */
    u16 question_extra_2; /* of the question, sent back with the answer */
    u16 question_answer;
    struct CardEffectArgs effect;
    struct CardEffectArgs effect_target; /* the chain link it answers, if any */
    struct QueuedAction action;
    u8 action_step;
    u8 cost_step;
    u8 select_target_step;
    enum EffectHandlerStep handler_step;
    u8 has_effect_target:1;
    u8 chain_length:7; /* never read */
    u8 unused_5E1[3];
};
ASSERT_SIZE(DuelEngine, 0x5E4);

extern struct DuelEngine DuelEngine;

#endif
