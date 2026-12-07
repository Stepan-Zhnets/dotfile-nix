{ settings, ... }: { assertions = [{ assertion = builtins.elem settings.networkMode [ "none" "zapret" "zapret2" "happ" ]; message = "Invalid networkMode."; }]; }
