{ ... }: { programs.yazi.settings = {
  opener.video = [{ run = "vlc \"$@\""; orphan = true; for = "unix"; }];
  opener.edit = [{ run = "nvim \"$@\""; block = true; for = "unix"; }];
  open.prepend_rules = [{ mime = "video/*"; use = "video"; }];
}; }
