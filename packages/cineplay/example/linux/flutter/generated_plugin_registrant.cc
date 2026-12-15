//
//  Generated file. Do not edit.
//

// clang-format off

#include "generated_plugin_registrant.h"

#include <cineplay_linux/cineplay_linux_plugin.h>
#include <multi_window_manager/multi_window_manager_plugin.h>

void fl_register_plugins(FlPluginRegistry* registry) {
  g_autoptr(FlPluginRegistrar) cineplay_linux_registrar =
      fl_plugin_registry_get_registrar_for_plugin(registry, "CineplayLinuxPlugin");
  cineplay_linux_plugin_register_with_registrar(cineplay_linux_registrar);
  g_autoptr(FlPluginRegistrar) multi_window_manager_registrar =
      fl_plugin_registry_get_registrar_for_plugin(registry, "MultiWindowManagerPlugin");
  multi_window_manager_plugin_register_with_registrar(multi_window_manager_registrar);
}
