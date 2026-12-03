add_executable(test_wii_native_bindings "${WIILLR_MENU_ROOT}/tests/test_native.c")
target_include_directories(test_wii_native_bindings PRIVATE include
  ${WIILLR_CORE_SOURCE_DIR}/dsp_lle/include ${WIILLR_POWERPC_SOURCE_DIR}/runtime/include)
target_compile_definitions(test_wii_native_bindings PRIVATE
  WIILLR_MENU_PICTURES=1 WIILLR_MM9_RENDERER=1)
target_link_libraries(test_wii_native_bindings PRIVATE gcn_runtime_core)
add_test(NAME wii_native_page_bindings COMMAND test_wii_native_bindings)
if(TARGET dr_native_chain)
  add_executable(test_wii_native_chain "${WIILLR_MENU_ROOT}/tests/test_native.c")
  target_include_directories(test_wii_native_chain PRIVATE include ${WIILLR_CORE_SOURCE_DIR}/include
    ${WIILLR_CORE_SOURCE_DIR}/dsp_lle/include ${WIILLR_POWERPC_SOURCE_DIR}/runtime/include)
  target_compile_definitions(test_wii_native_chain PRIVATE WIILLR_NATIVE_CHAIN=1
    WIILLR_NATIVE_OWNED_PAGES=0xffffffffu WIILLR_MM9_RENDERER=1 WIILLR_MENU_PICTURES=1)
  target_link_libraries(test_wii_native_chain PRIVATE gcn_runtime_core dr_native_chain)
  add_test(NAME wii_native_chain_bindings COMMAND test_wii_native_chain)
endif()

    add_executable(test_wii_wad "${WIILLR_MM9_ROOT}/tests/test_wad.cpp")
    target_include_directories(test_wii_wad PRIVATE native "${WIILLR_DSP_DONOR_SOURCE}/Externals/mbedtls/include")
    target_compile_definitions(test_wii_wad PRIVATE MBEDTLS_CONFIG_FILE="wad_crypto_config.h")
    target_link_libraries(test_wii_wad PRIVATE wii_wad)
    add_test(NAME wii_wad_import COMMAND test_wii_wad "${CMAKE_CURRENT_BINARY_DIR}")

add_executable(test_wii_menu_font "${WIILLR_MENU_ROOT}/tests/test_menu_font.cpp" native/menu_text.cpp native/menu_text_draw.cpp)
target_include_directories(test_wii_menu_font PRIVATE include ${WIILLR_CORE_SOURCE_DIR}/include)
add_test(NAME wii_menu_font_resources COMMAND test_wii_menu_font)
add_executable(test_wii_mm9_overlay "${WIILLR_MM9_ROOT}/tests/test_mm9_overlay.cpp" "${WIILLR_MM9_ROOT}/native/mm9_overlay.cpp" native/menu_text.cpp)
target_include_directories(test_wii_mm9_overlay PRIVATE include ${WIILLR_CORE_SOURCE_DIR}/include)
add_test(NAME wii_mm9_overlay_contract COMMAND test_wii_mm9_overlay)
add_executable(test_wii_mm9_compositor "${WIILLR_MM9_ROOT}/tests/test_mm9_compositor.cpp" "${WIILLR_MM9_ROOT}/native/mm9_compositor.cpp")
target_include_directories(test_wii_mm9_compositor PRIVATE include)
add_test(NAME wii_mm9_compositor_contract COMMAND test_wii_mm9_compositor)
add_executable(test_wii_mm9_mods "${WIILLR_MM9_ROOT}/tests/test_mm9_mods.c")
target_include_directories(test_wii_mm9_mods PRIVATE include ${WIILLR_CORE_SOURCE_DIR}/include
  ${WIILLR_CORE_SOURCE_DIR}/dsp_lle/include ${WIILLR_POWERPC_SOURCE_DIR}/runtime/include)
add_test(NAME wii_mm9_mod_controls COMMAND test_wii_mm9_mods)

add_executable(test_wii_menu_transform "${WIILLR_MENU_ROOT}/tests/test_menu_transform.cpp" "${WIILLR_MENU_ROOT}/native/menu_transform.cpp")
target_include_directories(test_wii_menu_transform PRIVATE include ${WIILLR_CORE_SOURCE_DIR}/include)
target_link_libraries(test_wii_menu_transform PRIVATE gcn_runtime_core)
add_test(NAME wii_menu_transform_contract COMMAND test_wii_menu_transform)
if(CMAKE_CXX_COMPILER_ID MATCHES "GNU|Clang")
  set_property(SOURCE "${WIILLR_MENU_ROOT}/native/menu_transform.cpp" APPEND PROPERTY COMPILE_OPTIONS -ffp-contract=off)
endif()

add_executable(test_wii_menu_frame_quad "${WIILLR_MENU_ROOT}/tests/test_menu_frame_quad.c")
target_compile_definitions(test_wii_menu_frame_quad PRIVATE
  WIILLR_MENU_FRAME_MODE=0 WIILLR_MENU_TRANSFORM=0)
target_link_libraries(test_wii_menu_frame_quad PRIVATE wii_boot)
add_test(NAME wii_menu_utility_quads COMMAND test_wii_menu_frame_quad)
    add_executable(test_wii_launcher_mods "${WIILLR_MM9_ROOT}/tests/test_launcher_mods.c" "${WIILLR_MM9_ROOT}/src/launcher_mods.c")
    target_include_directories(test_wii_launcher_mods PRIVATE ${WIILLR_UI_SOURCE_DIR}/src)
    target_link_libraries(test_wii_launcher_mods PRIVATE SDL3::SDL3 wii_boot recomp-persistence-core::core)
    add_test(NAME wii_launcher_mods COMMAND test_wii_launcher_mods "${CMAKE_CURRENT_BINARY_DIR}")
if(CMAKE_C_COMPILER_ID MATCHES "GNU|Clang")
      add_executable(test_wii_menu_launcher "${WIILLR_MENU_ROOT}/tests/test_menu_launcher.c" src/launcher.c
        ${WIILLR_UI_SOURCE_DIR}/src/common/sha256.c)
      target_include_directories(test_wii_menu_launcher PRIVATE include ${WIILLR_CORE_SOURCE_DIR}/include
        ${WIILLR_CORE_SOURCE_DIR}/dsp_lle/include ${WIILLR_UI_SOURCE_DIR}/src ${WIILLR_UI_SOURCE_DIR}/src/common)
      target_compile_definitions(test_wii_menu_launcher PRIVATE SDL_STATIC_LIB=1 SDL_MAIN_HANDLED
        LNG_SDL3=1 WIILLR_MM9_RENDERER=0)
      target_compile_options(test_wii_menu_launcher PRIVATE -ffunction-sections -fdata-sections)
      if(APPLE)
        target_link_options(test_wii_menu_launcher PRIVATE -Wl,-dead_strip)
      else()
        target_link_options(test_wii_menu_launcher PRIVATE -Wl,--gc-sections)
      endif()
      if(CMAKE_C_COMPILER_ID STREQUAL "GNU")
        # MinGW PE unwind sections retain unused window/session callbacks.
        # Retire those unreachable paths before linking this headless test.
        target_compile_options(test_wii_menu_launcher PRIVATE -flto)
        target_link_options(test_wii_menu_launcher PRIVATE -flto)
      endif()
      target_link_libraries(test_wii_menu_launcher PRIVATE SDL3::SDL3 wii_diagnostics recomp-persistence-core::core)
      add_test(NAME wii_menu_startup_launcher COMMAND test_wii_menu_launcher "${CMAKE_CURRENT_BINARY_DIR}")
      add_executable(test_wii_launcher_window "${WIILLR_MENU_ROOT}/tests/test_launcher_window.c"
        ${WIILLR_UI_SOURCE_DIR}/src/common/sha256.c)
      target_include_directories(test_wii_launcher_window PRIVATE include ${WIILLR_CORE_SOURCE_DIR}/include
        ${WIILLR_CORE_SOURCE_DIR}/dsp_lle/include ${WIILLR_UI_SOURCE_DIR}/src ${WIILLR_UI_SOURCE_DIR}/src/common)
      target_compile_definitions(test_wii_launcher_window PRIVATE SDL_STATIC_LIB=1 SDL_MAIN_HANDLED
        LNG_SDL3=1 WIILLR_MM9_RENDERER=0)
      target_compile_options(test_wii_launcher_window PRIVATE -ffunction-sections -fdata-sections)
      if(APPLE)
        target_link_options(test_wii_launcher_window PRIVATE -Wl,-dead_strip)
      else()
        target_link_options(test_wii_launcher_window PRIVATE -Wl,--gc-sections)
      endif()
      if(CMAKE_C_COMPILER_ID STREQUAL "GNU")
        target_compile_options(test_wii_launcher_window PRIVATE -flto)
        target_link_options(test_wii_launcher_window PRIVATE -flto)
      endif()
      target_link_libraries(test_wii_launcher_window PRIVATE SDL3::SDL3 wii_diagnostics recomp-persistence-core::core)
      add_test(NAME wii_menu_retained_window COMMAND test_wii_launcher_window "${CMAKE_CURRENT_BINARY_DIR}")
    endif()