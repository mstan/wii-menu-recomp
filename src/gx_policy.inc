/* SPDX-License-Identifier: GPL-3.0-or-later */
#include "wiillr/mm9_dlc.h"
#include "wiillr/mm9_mods.h"
#if WIILLR_MENU_PICTURES
#include "wiillr/menu_picture_hook.h"
#include "wiillr/menu_frame_hook.h"
#endif
#if WIILLR_MM9_RENDERER
#include "wiillr/mm9_renderer_hook.h"
#endif
static void product_gx_bind(WiiGx* g){wii_mm9_dlc_bind(g);wii_mm9_mods_bind(g);}
static const char* product_gx_caption(const WiiGx* g){
    if(g->title==0x1000157523945ull)return "Mega Man 9";
    if(g->title==0x100000002ull)return "Wii Menu";
    return "Wii";
}
static bool product_gx_sideways(const WiiGx* g){return g->title==0x1000157523945ull;}
static bool product_gx_widescreen(const WiiGx* g){
#if WIILLR_MENU_PICTURES
    return wii_menu_frame_widescreen(g);
#else
    (void)g;return false;
#endif
}
static bool product_gx_typing(const WiiGx* g){
#if WIILLR_IOS_NATIVE && WIILLR_MENU_PICTURES
    return wii_menu_frame_keyboard_visible(g);
#else
    (void)g;return false;
#endif
}
static bool product_gx_start(WiiGx* g){
#if WIILLR_MENU_PICTURES || WIILLR_MM9_RENDERER
    GcWiiNativeRenderGetApi native_get=(GcWiiNativeRenderGetApi)wii_gx_extension(g,"gc_wii_native_render_get_api");
    const GcWiiNativeRenderApi* native_api=native_get?native_get(GC_WII_NATIVE_RENDER_ABI):NULL;
    GcWiiNativeGuiGetApi gui_get=(GcWiiNativeGuiGetApi)wii_gx_extension(g,"gc_wii_native_gui_get_api");
    GcWiiNativeGuiLayersGetApi layers_get=(GcWiiNativeGuiLayersGetApi)wii_gx_extension(g,"gc_wii_native_gui_layers_get_api");
    GcWiiNativeGuiMaskGetApi mask_get=(GcWiiNativeGuiMaskGetApi)wii_gx_extension(g,"gc_wii_native_gui_mask_get_api");
    GcWiiNativeGuiEffectsGetApi effects_get=(GcWiiNativeGuiEffectsGetApi)wii_gx_extension(g,"gc_wii_native_gui_effects_get_api");
#if WIILLR_MENU_PICTURES
    GcWiiNativeGuiProgramGetApi program_get=(GcWiiNativeGuiProgramGetApi)wii_gx_extension(g,"gc_wii_native_gui_program_get_api");
#endif
    const GcWiiNativeGuiApi* gui_api=gui_get?gui_get(GC_WII_NATIVE_GUI_ABI):NULL;
#if WIILLR_MENU_PICTURES
    if(!wii_menu_picture_hook_start(g,native_api,gui_api))return false;
    if(layers_get)wii_menu_picture_hook_layers(layers_get(GC_WII_NATIVE_GUI_LAYERS_ABI));
    if(mask_get)wii_menu_picture_hook_mask(mask_get(GC_WII_NATIVE_GUI_MASK_ABI));
    if(effects_get)wii_menu_picture_hook_effects(effects_get(GC_WII_NATIVE_GUI_EFFECTS_ABI));
    if(program_get)wii_menu_picture_hook_program(program_get(GC_WII_NATIVE_GUI_PROGRAM_ABI));
#endif
#if WIILLR_MM9_RENDERER || WIILLR_MENU_FRAME_ACTIVE
    GcWiiNativeFrameGetApi frame_get=(GcWiiNativeFrameGetApi)wii_gx_extension(g,"gc_wii_native_frame_get_api");
    const GcWiiNativeFrameApi* frame_api=frame_get?frame_get(GC_WII_NATIVE_FRAME_ABI):NULL;
#if WIILLR_MM9_RENDERER
    if(!wii_mm9_renderer_hook_start(g,native_api,frame_api))return false;
    if(!wii_mm9_renderer_bind_hbm(native_api,gui_api,
        layers_get?layers_get(GC_WII_NATIVE_GUI_LAYERS_ABI):NULL,
        mask_get?mask_get(GC_WII_NATIVE_GUI_MASK_ABI):NULL,
        effects_get?effects_get(GC_WII_NATIVE_GUI_EFFECTS_ABI):NULL))return false;
#endif
#if WIILLR_MENU_FRAME_ACTIVE
    if(!wii_menu_frame_start(g,native_api,frame_api))return false;
    GcWiiNativeCaptureGetApi capture_get=(GcWiiNativeCaptureGetApi)wii_gx_extension(g,"gc_wii_native_capture_get_api");
    GcWiiNativeDisplayGetApi display_get=(GcWiiNativeDisplayGetApi)wii_gx_extension(g,"gc_wii_native_display_get_api");
    if(capture_get)wii_menu_frame_capture(capture_get(GC_WII_NATIVE_CAPTURE_ABI));
    if(display_get)wii_menu_frame_display(display_get(GC_WII_NATIVE_DISPLAY_ABI));
#endif
#endif
#endif
    (void)g;return true;
}
static bool product_gx_output(WiiGx* g,const GcWiiNativeOutputApi* output){
    (void)g;
#if WIILLR_MM9_RENDERER
    if(!output)return false;
    wii_mm9_renderer_bind_output(output);
#else
    (void)output;
#endif
    return true;
}
static void product_gx_stop(void){
    product_gx_bind(NULL);
#if WIILLR_MM9_RENDERER
    wii_mm9_renderer_hook_stop();
#endif
#if WIILLR_MENU_PICTURES
    wii_menu_frame_stop();wii_menu_picture_hook_stop();
#endif
}
