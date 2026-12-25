#include "global.h"

s32 WaitOnLinkError(void) {
    return (u16)RunLinkCableWarning();
}
