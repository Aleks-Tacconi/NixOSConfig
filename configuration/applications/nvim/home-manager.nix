{
  pkgs,
  lib,
  ...
}:

{
  home.packages = [
    (pkgs.neovim.override {
      withPython3 = true;
      extraPython3Packages =
        ps: with ps; [
          pynvim
          jupyter-client
          nbformat
          pyperclip
          pillow
          cairosvg
          ipykernel
        ];
      wrapperArgs = [
        "--suffix"
        "PATH"
        ":"
        (lib.makeBinPath [ pkgs.imagemagick ])
      ];
    })
  ];

  home.file.".local/share/applications/nvim.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=Neovim (Wrapper)
    Exec=ghostty -e nvim %F
    Icon=nvim
    NoDisplay=true
    MimeType=text/plain;text/markdown;text/x-c;text/x-c++;text/x-chdr;text/x-csrc;text/x-python;text/x-shellscript;application/json;application/xml;application/yaml;text/css;text/html;
  '';

}
