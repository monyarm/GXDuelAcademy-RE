#include "global.h"
#include "game/debug.h"
#include "game/objanime.h"
#include "strings/debug_strings.h"

/* one frame of the animation; 0 when it has ended */
u16 ObjAnimeUpdate(struct ObjAnime *obj) {
    u8 count = obj->anim->count;
    const struct SpriteStep *step;

    if (obj->ended) return 0;
    if (obj->wait == 0) AgbAssert(str_system_s_opdobj_c, 243, str_pwork_canmwait_0, 1);
    if (--obj->wait == 0) {
        if (obj->frame >= count) AgbAssert(str_system_s_opdobj_c, 247, str_pwork_canmcrntfrm_frmnum, 1);
        if (obj->reverse) {
            if ((s8)--obj->frame < 0) {
                if (!obj->loop) {
                    obj->ended = 1;
                    return 0;
                }
                obj->frame = count - 1;
            }
        } else {
            if (++obj->frame == count) {
                if (!obj->loop) {
                    obj->ended = 1;
                    return 0;
                }
                obj->frame = 0;
            }
        }
        step = &obj->anim->steps[obj->frame];
        if (obj->fixed_wait) {
            obj->wait = obj->speed;
        } else if (obj->speed) {
            obj->wait = step->duration / obj->speed;
        } else {
            obj->wait = 1;
        }
        if (obj->wait == 0) obj->wait = 1;
        ObjAnimeGetPattern(obj, step->pattern);
    }
    return 1;
}
