{ lib, stdenvNoCC, fetchurl }:
let
  version = lib.removePrefix "pnpm@" (lib.importJSON ../ident/package.json).packageManager;
  platforms = {
    aarch64-darwin = {
      name = "darwin-arm64";
      hash = "sha512-sF+yohYk6yuNyjy7OLTpbBgEznZGgjlXKGUhcyWUcI5+kL8UoJeIUcZM+61KzU0FF9BxPRBj2/fW/nv7GL7RTw==";
    };
    aarch64-linux = {
      name = "linux-arm64-musl";
      hash = "sha512-SZRf0B7od6TbmB/Sa5LL3A4GdrtIlHXHN2kiHY48QrADfpt0bHt5wfDJLQ1XOKZ8s/DVmNa1CwzvcA3GWMMUnA==";
    };
    x86_64-linux = {
      name = "linux-x64-musl";
      hash = "sha512-/3CHpS4jVlJMAHU3CVFs3YBVVOS40ZCBvrNbfOfqY+KnCO+/pjFqBxzkjmIXVP+mtmd8eJMIsJt/wpea7qenwg==";
    };
  };
  platform = platforms.${stdenvNoCC.hostPlatform.system};
  package = "exe.${platform.name}";
in
stdenvNoCC.mkDerivation {
  pname = "pnpm";
  inherit version;
  src = fetchurl {
    url = "https://registry.npmjs.org/@pnpm/${package}/-/${package}-${version}.tgz";
    inherit (platform) hash;
  };
  dontStrip = true;
  installPhase = ''
    install -Dm755 pnpm "$out/bin/pnpm"
  '';
}
