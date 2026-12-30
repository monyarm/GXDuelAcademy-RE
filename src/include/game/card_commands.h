#ifndef GAME_CARD_COMMANDS_H
#define GAME_CARD_COMMANDS_H

#include "structs/DuelField.h"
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

/* RunFieldCommands and RunResponseCommands, 0 while they go on */
enum FieldCommandsResult
{
    FIELD_COMMANDS_LEFT = 1,   /* with B */
    FIELD_COMMANDS_CHOSEN = 2, /* DuelState.command */
};

/* RunCardCommand then carries the chosen command out, a step at a time */
#define START_CARD_COMMAND()                 \
    DUEL_FIELD->select.command_running = 1;  \
    DUEL_FIELD->select.command_step = 0;     \
    DUEL_FIELD->select.summon_cost_step = 0; \
    DUEL_FIELD->select.summon_cost_paid = 0

/* change the local `commands` of the function that collects them */
#define ALLOW_COMMAND(command)  commands |= MASK_BIT(command)
#define FORBID_COMMAND(command) commands &= ~MASK_BIT(command)

#endif
