#ifndef SFX_DIRECT_H
#define SFX_DIRECT_H

/* A built-in sound effect (ROM sfx_direct_table; tools/export_sfx_direct.py, sfx_direct.json) */
struct SfxDirect
{
    const u8 *tracks[8];    /* one track used */
    u8 params[4];           /* sfx_direct.json params; _F_080F091C reads params[0] */
}; /* size 0x24 */

extern const struct SfxDirect sfx_direct_table[];

#endif
