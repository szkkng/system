{ pkgs, ... }:
{
  programs.git = {
    enable = true;
    ignores = [
      ".direnv"
      ".envrc"
    ];
    signing.format = null;
    settings = {
      user = {
        name = "Kengo Suzuki";
        email = "git@kengo.dev";
        signingKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIM9NbaOSCLJlNBuZdh8/Z1PRx6zRj68ASmaFgGFJsYdP";
      };
      gpg = {
        format = "ssh";
        ssh.program =
          if pkgs.stdenv.hostPlatform.isDarwin then
            "/Applications/1Password.app/Contents/MacOS/op-ssh-sign"
          else
            "${pkgs._1password-gui}/bin/op-ssh-sign";
      };
      commit = {
        gpgsign = true;
      };
      alias = {
        st = "status";
        ci = "commit";
        co = "checkout";
        sw = "switch";
        last = "log -1";
        logol = "log --oneline";
      };
      init = {
        defaultBranch = "main";
      };
      fetch = {
        prune = "true";
      };
      core = {
        editor = "nvim";
        autocrlf = "input";
        ignorecase = "false";
      };
      pull = {
        ff = "only";
      };
      sendemail = {
        smtpserver = "smtp.fastmail.com";
        smtpuser = "hi@kengo.dev";
        smtpencryption = "ssl";
        smtpserverport = 465;
      };
    };
  };
}
