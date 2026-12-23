#include "global.h"
#include "structs/LayerManager.h"

/* a record of 20 bytes per character on stage, from 0x1C8 on */
struct StageNpcState
{
    u8 unk_0[0x1C8];
    u32 unk_1C8_0:1;
    u32 active:1;
    u32 unk_1C8_2:30;
};

/* waits while the character (36: any) moves */
s32 EventNpcActive(const u16 *args) {
    u16 character = args[0];
    s32 done = 1;
    u32 i;

    for (i = 0; i < 2; i++)
        if ((RoomNpcs.layers[i].unk_0 == character || character == 36) &&
            ((struct StageNpcState *)((u8 *)&RoomNpcs + i * 20))->active)
            done = 0;
    return done;
}
