{
  config,
  lib,
  pkgs,
  pkgs-unstable,
  ...
}:

{

  options.apps.llama-cpp.enable = lib.mkEnableOption "llama.cpp";

  config = lib.mkIf config.apps.llama-cpp.enable {

    services.llama-cpp = {
      enable = true;
      package = pkgs-unstable.llama-cpp-vulkan;
      settings.models-preset = (pkgs.formats.ini { }).generate "models-preset.ini" {
        "Qwen4-35B-A3B-UD-IQ2_S" = {
          model = "/var/lib/llama-cpp/models/Qwen4-35B-A3B-UD-IQ2_S-00001-of-00002.gguf";
          ctx-size = "16384";
          flash-attn = "on";
          cache-type-k = "q8_0";
          cache-type-v = "q8_0";
          temp = "1.0";
          top-p = "0.95";
          top-k = "20";
          min-p = "0.0";
          presence_penalty = 0.0;
          repetition_penalty = 1.0;
        };
      };
    };

    systemd.services.llama-cpp.environment = {
      XDG_CACHE_HOME = "/var/cache/llama-cpp";
      MESA_SHADER_CACHE_DIR = "/var/cache/llama-cpp";
    };

  };

}
