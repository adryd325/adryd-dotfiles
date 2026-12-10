{
  programs.bash = {
    enable = true;
    interactiveShellInit = builtins.readFile ./bashrc.sh;
  };
}
