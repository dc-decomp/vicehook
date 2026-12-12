// MacBox (macbox-gdk) plugin API, version 1, as its docs/plugins.md gives it.
// MacBox loads ViceHook.dll from its plugin folder and calls macbox_plugin_init
// with this table. The overlay functions composite an RGBA8 picture over each
// frame on Metal present, so ViceHook needs no window of its own there.
#pragma once
#include <stddef.h>
#include <stdint.h>

struct MacboxPluginApi {
    uint32_t api_version;
    uint32_t struct_size;
    uint32_t title_id;
    uint32_t _reserved;
    void* title_base;
    size_t title_size;
    const char* title_name;
    const char* plugins_root;
    void (*log)(uint32_t level, const char* plugin, const char* msg);
    uint64_t (*overlay_register)(const char* name);
    void (*overlay_unregister)(uint64_t handle);
    void (*overlay_clear)(uint64_t handle);
    void (*overlay_rect)(uint64_t handle, float x, float y, float w, float h, uint32_t rgba);
    void (*overlay_text)(uint64_t handle, float x, float y, const char* text, uint32_t rgba, float scale);
    void (*overlay_blit_rgba)(uint64_t handle, uint32_t w, uint32_t h, const uint8_t* rgba_pixels, uint32_t stride_bytes);
    void (*overlay_commit)(uint64_t handle);
    void (*overlay_get_size)(uint32_t* out_w, uint32_t* out_h);
};

// The table MacBox passed, or null when ViceHook does not run under MacBox.
const MacboxPluginApi* macboxApi();
