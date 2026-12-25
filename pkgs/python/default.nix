{ music-py, python313 }:

python313.withPackages (
  ps: with ps; [
    # Python Tooling
    pip
    pipx
    virtualenv
    # Libraries
    aiohttp
    passlib
    pid
    music-py
    z3-solver
    # CLI Tools
    sh
    shodan
  ]
)
