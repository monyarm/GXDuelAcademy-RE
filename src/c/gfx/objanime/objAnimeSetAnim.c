#include "global.h"
#include "game/debug.h"
#include "game/objanime.h"
#include "strings/debug_strings.h"

/* starts animation number ANIM */
void ObjAnimeSetAnim(struct ObjAnime *obj, u16 anim, u16 loop) {
    const struct SpriteSection *anims = (const void *)obj->layout + obj->layout->anims;
    const u32 *offsets = anims->offsets;
    const struct SpriteStep *step;
    u32 first = 1;

    if (anim >= anims->count)
        AgbAssert(str_system_s_opdobj_c, 209, str_anmno_aob_anmsect_header_p_anmsect_anmnu, 1);
    obj->anim = (const void *)anims + offsets[anim];
    if (obj->reverse) first = obj->anim->count;
    step = (const struct SpriteStep *)obj->anim + first;
    obj->frame = obj->reverse ? obj->anim->count - 1 : 0;
    if (obj->fixed_wait) {
        obj->wait = obj->speed;
    } else if (obj->speed) {
        obj->wait = step->duration / obj->speed;
    } else {
        obj->wait = 1;
    }
    if (obj->wait == 0) obj->wait = 1;
    obj->loop = loop;
    obj->ended = 0;
    ObjAnimeGetPattern(obj, step->pattern);
}
