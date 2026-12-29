#include "global.h"
#include "characters.h"
#include "structs/LayerManager.h"

/* waits while the character (CHARACTER_EVERYONE: any) moves */
s32 EventNpcActive(const u16 *args) {
    Character16 character = args[0];
    s32 done = 1;
    u32 i;

    for (i = 0; i < 2; i++)
        if ((RoomNpcs.manager.layers[i].character == character || character == CHARACTER_EVERYONE) &&
            RoomNpcs.slides[i].moving)
            done = 0;
    return done;
}
