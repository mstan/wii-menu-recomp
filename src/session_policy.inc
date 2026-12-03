/* SPDX-License-Identifier: GPL-3.0-or-later */
#include "wiillr/menu_grid.h"
static void product_fs_attach(WiiFs* fs){wii_menu_grid_library_attach(fs);}
#ifdef RECOMP_LAUNCHER
/* Attach shared controls/settings to an explicitly windowed Menu boot.
 * The caller has already loaded the original boot image and copied NAND. */
bool wii_launcher_menu_session(const char* image);

static bool product_before_gx(WiiMachine* machine,CPUState* cpu,bool launcher,const char* visible_window,const char* image){
    if(package && wii_package_menu(package) && machine->ios.fs) {
        const uint32_t rtc=gcn_exi_rtc_latch_clock(&machine->exi,cpu->cycles,GCN_RTC_WII_CORE_CLOCK_HZ);
        const WiiMenuWelcomeResult welcome=wii_fs_menu_welcome(machine->ios.fs,rtc);
        printf("{\"menu_welcome_result\":%d,\"guest_started\":false}\n",(int)welcome);
    }
    u64 session_title=0;
    if(!launcher && visible_window && !strcmp(visible_window,"1") && machine->ios.fs &&
       wii_fs_boot_title(machine->ios.fs,&session_title) && session_title==0x0000000100000002ull &&
       !wii_launcher_menu_session(image)) {
        fprintf(stderr,"Wii Menu controls/settings setup failed\n");
        return false;
    }
    return true;
}
#endif
