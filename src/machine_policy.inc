/* SPDX-License-Identifier: GPL-3.0-or-later */
#if WIILLR_MENU_PICTURES
#include "wiillr/menu_frame_hook.h"
#endif
static bool product_gather(WiiMachine* m,CPUState* cpu,u32 address,u64 value,unsigned width){
#if WIILLR_MENU_PICTURES
    return wii_menu_frame_gather(m,cpu,address,value,width);
#else
    (void)m;(void)cpu;(void)address;(void)value;(void)width;return false;
#endif
}
