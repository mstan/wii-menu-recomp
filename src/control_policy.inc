/* SPDX-License-Identifier: GPL-3.0-or-later */
  bool product_command(const std::vector<std::string>& args,std::string& output){
    if(args[0]=="menu-grid" && (args.size()==1 || args.size()==2 || args.size()==4)) {
      if(args.size()>1) {
        if(gx->title!=0x100000002ull || (args[1]!="on" && args[1]!="off"))throw std::runtime_error("Menu only");
        if(args.size()==4)wii_menu_grid_extent(unsigned(number(args[2],10)),unsigned(number(args[3],10)),true);
        wii_menu_grid_configure(args[1]=="on");
      }
      char out[1024];wii_menu_grid_status(out,sizeof out);output=out;return true;
    }
    if(args[0]=="game-actions" && args.size()==2) {
      const auto held=number(args[1],10);
      if(!paused || held>3)throw std::runtime_error("paused game actions required");
      wii_mm9_mods_test_actions(unsigned(held));output="{\"ok\":true}";return true;
    }
    if(args[0]=="gameplay-mods" && args.size()==1) {
      char result[4096];if(wii_mm9_mods_status(result,sizeof result)<=0)throw std::runtime_error("mod status unavailable");
      output=result;return true;
    }
    return false;
  }
