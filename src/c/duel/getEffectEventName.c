#include "global.h"
#include "strings/system_string.h"
#include "effect_event_names.inc"

inline int inline_fn(int arg0) {
    return arg0;
}

s32 GetEffectEventName(u32 event) {
    switch (inline_fn(event - 1)) {
        EFFECT_EVENT_NAME_CASES
        default:
            return 0;
    }
}
