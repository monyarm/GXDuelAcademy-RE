#include "global.h"
#include "structs/DuelFieldState.h"

s32 GetPlacePoint(u16 place);
s32 GetFieldCursorPosition(u16 place);
s32 GetPlacePositionLayout2(u16 place);

s32 GetCursorPosition(u16 place, s32 unused, s32 position) {
    s32 result;

    switch ((s32)DuelFieldState.layout) {
        case 0:
            result = GetPlacePoint(place);
            break;
        case 1:
            result = GetFieldCursorPosition(place);
            break;
        case 2:
            result = GetPlacePositionLayout2(place);
            break;
        default:
            goto end;
    }
    position = result;
end:
    return position;
}
