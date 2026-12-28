#include "global.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"

inline int inline_fn(int value) {
    return value;
}

#define LABEL_CASE(name, value, label) \
    case value - 1:                    \
        return (s32)label;

s32 GetEffectEventName(u32 event) {
    switch (inline_fn(event - 1)) {
        EACH_EFFECT_EVENT(LABEL_CASE)
        default:
            return 0;
    }
}
