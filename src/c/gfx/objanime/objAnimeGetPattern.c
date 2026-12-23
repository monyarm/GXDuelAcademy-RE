#include "global.h"
#include "game/debug.h"
#include "game/objanime.h"
#include "strings/debug_strings.h"

void ObjAnimeGetPattern(struct ObjAnime *obj, u16 pattern) {
    const struct SpriteSection *patterns = (const void *)obj->layout + obj->layout->patterns;
    const u32 *offsets = patterns->offsets;

    if (pattern >= patterns->count)
        AgbAssert(str_system_s_opdobj_c, 189, str_ptnno_aob_ptnsect_header_p_ptnsect_ptnnu, 1);
    obj->pattern = (const void *)patterns + offsets[pattern];
}
