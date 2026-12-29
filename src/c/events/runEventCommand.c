#include "global.h"
#include "game/event.h"

extern u16 (*const table_17D6FAC[])(const u16 *args);

u16 RunEventCommand(enum CommandId command, const u16 *args) {
    return table_17D6FAC[command](args);
}
