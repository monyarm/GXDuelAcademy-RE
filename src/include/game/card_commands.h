#ifndef GAME_CARD_COMMANDS_H
#define GAME_CARD_COMMANDS_H

#include "structs/DuelState.h"

/* when the player looks at the commands of a card (a mask) */
enum CommandTiming
{
    TIMING_UNK_0 = MASK_BIT(0), /* set in every value but 0; not tested */
    TIMING_FREE = MASK_BIT(1),
    TIMING_AFTER_EVENT = MASK_BIT(2), /* EffectContext.respond_to[0] */
    TIMING_IN_CHAIN = MASK_BIT(3),    /* EffectContext.respond_to[1] */
};
typedef enum CommandTiming CommandTiming16 __attribute__((mode(HI)));

/* change the local `commands` of the function that collects them */
#define ALLOW_COMMAND(command)  commands |= MASK_BIT(command)
#define FORBID_COMMAND(command) commands &= ~MASK_BIT(command)

#endif
