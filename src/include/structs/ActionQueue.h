#ifndef ACTION_QUEUE_H
#define ACTION_QUEUE_H

/* one action of the queue: its id (enum Action, ACTION_PLAYER_1 for player 1) and its parameters */
struct QueuedAction
{
    u16 id;
    u16 params[3];
};

/* The duel's action queue: QueueAction / QueueActionParam(s) append to it, RunActionQueue takes the
   actions out one by one and calls RunAction every frame until the action clears `running`.
   Behind it lie the card moves SendCardToGraveyard collects for ProcessCardActions. */
struct ActionQueue
{
    struct QueuedAction current;
    u8 current_length;
    u8 unused_9[3];
    struct QueuedAction queue[256];
    u8 lengths[256]; /* halfwords used by each queued action: the id and its parameters */
    u8 count;
    u32 step:7; /* frames or states the running action went through, 0 at its start */
    /* the next three fields are only ever cleared, never read */
    u32 unused_90D_7:7 __attribute__((packed));
    u16 unused_90E_6:7 __attribute__((packed));
    u8 unused_90F_5:7 __attribute__((packed));
    u8 unused_910_4:1;
    s8 running:1; /* tested by its sign in RunAction's callers */
    u8 unused_910_6:2;
    u8 unused_911[0x53];
    u8 moved_cards[256]; /* locations of the cards to move */
    u8 moved_by[256];    /* the location of the card that moves each of them, 0xFF none */
    u16 move_flags[256]; /* CARD_DESTINATION_*, CARD_MOVE_* */
    u8 move_count;
    u8 unused_D65[11];
};
ASSERT_SIZE(ActionQueue, 0xD70); /* cleared by _F_08022B6C */

extern struct ActionQueue ActionQueue;

/* the player an action is for, 0 or 1 */
#define ACTION_PLAYER() (ActionQueue.current.id >> 15)
/* which action it is (enum Action), without its player */
#define ACTION_ID() (ActionQueue.current.id & 0xFFF)

#endif
