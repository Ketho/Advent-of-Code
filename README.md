https://adventofcode.com/

## Setup
Running Lua on [WSL](https://learn.microsoft.com/en-us/windows/wsl/install)
```sh
# venv
sudo apt install python3-pip python3-venv -y
python3 -m venv .venv
source .venv/bin/activate

# hererocks
sudo apt install libreadline-dev unzip -y
pip install git+https://github.com/luarocks/hererocks
hererocks .lua -l 5.4 -r latest
source .lua/bin/activate
```
