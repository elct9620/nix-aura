{ pkgs ? import <nixpkgs> { } }:
with pkgs;
rustPlatform.buildRustPackage rec {
  pname = "leaf";
  version = "1.29.4";

  src = fetchFromGitHub {
    owner = "RivoLink";
    repo = "leaf";
    rev = "${version}";
    sha256 = "sha256-u9QtowcbomXkMC0+Pem6RIh/xTrz7KhHK6Yi7tTkpH4=";
  };

  cargoHash = "sha256-DhbpkVMH0hx93M+CYQG41oD3XeiBsNGLxKsPXAmveT0=";

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ oniguruma ];

  doCheck = false;

  meta = with lib; {
    description = "A friendly terminal Markdown previewer";
    homepage = "https://github.com/RivoLink/leaf";
    license = licenses.mit;
    mainProgram = "leaf";
  };
}
