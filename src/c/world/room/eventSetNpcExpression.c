#include "global.h"
#include "structs/LayerManager.h"
#include "structs/RoomState.h"

extern u8 MessageText[];

void SetLayerExpression(u16 npc, u16 expression, void *);

/* number: character * 10 + expression; 1 on the second call */
s32 EventSetNpcExpression(s32 number) {
    u32 character = Div(number, 10);
    s32 expression = Mod(number, 10);

    if (!RoomState.called_before) {
        u32 i;

        RoomState.called_before = 1;
        for (i = 0; i < 2; i++) {
            if (RoomNpcs.manager.layers[i].character == character) {
                SetLayerExpression(i, expression, MessageText);
                break;
            }
        }
        return 0;
    }
    RoomState.called_before = 0;
    return 1;
}
