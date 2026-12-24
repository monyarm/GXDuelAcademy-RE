#include "global.h"
#include "structs/LayerManager.h"

/* waits while the character (36: any) moves */
s32 EventNpcActive(const u16 *args) {
    u16 character = args[0];
    s32 done = 1;
    u32 i;

    for (i = 0; i < 2; i++)
        if ((RoomNpcs.manager.layers[i].character == character || character == 36) &&
            RoomNpcs.slides[i].moving)
            done = 0;
    return done;
}
