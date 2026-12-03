{ ... }:
{
  programs.git = {
    enable = true;

    settings = {

      user = {
        name = "gleb";
        email = "116607327+loeclos@users.noreply.github.com";
      };

      init.defaultBranch = "main";

      credential.helper = [
        ""
        "!gh auth git-credential"
      ];

      gpg.format = "openpgp";
      commit.gpgsign = true;
      tag.gpgSign = true;
      user.signingkey = "B84DC9FA7E2673FD";

    };

  };
}
