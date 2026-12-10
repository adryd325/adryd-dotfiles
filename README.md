```ansi
[36m  /\  [0m .adryd (adryd-dotfiles)
[36m  \ \ [0m version 8
[36m/~/\_\[0m 

> bash -c "`curl -s adryd.co/install.sh`"
> bash -c "`wget -o- adryd.co/install.sh`"
```

This repo started many years ago as my dotfiles. It has since grown to contain 
system deploy scripts, then server config files, and now nixfiles defining my 
infrastructure. Oops!

It's grown to be a total mess which I'm working to fix as I learn Nix more.

Despite the fact that I use NixOS as my main OS, I still want to keep some parts
of this configuration portable. Things like my bashrc, inputrc, and gitconfig
are still installable on just about anything

I'm still quite proud of the archinstall script I made back in v6 if you want to 
`git checkout` that branch to take a look c:

## Installation folder

This should be installed to "~/.adryd" for desktops and user only 
configurations. For servers it should be installed to "/opt/adryd-dotfiles".

Generally adryd.co/install.sh will handle the placement of the repo for you.

## Deploying

Steps that require manual intervention should be labeled with 
`# MANUAL INTERVENTION` comments describing what steps must be taken to restore
full functionality.

### Linux Desktops

#### Initialisation

Rough steps cause I haven't bothered automating it yet

1. Partition the disks and mount them how you'd like them
2. Clone the repo into the new home folder at ~/.adryd
3. Run that nixos generate hardware config script
4. While you're in the nixos installer and have a GUI, copy your mounts into
   the hardware config for the desktop in ~/.adryd
5. Run nixos install or whatever
6. Reboot into the new machine
7. Run HOSTNAME=newHostname ~/.adryd/install.sh

#### Once set up

For changes to the nix config run `nh os switch .`

For portable components like ssh config run install.sh

### Proxmox LXCs running NixOS

Don't use adryd.co/install.sh for these. Instead, from a desktop machine, run

```bash
nh os switch . --hostname $host --target-hostname $host
```

## Bash style guide
For the most part just follow 
[Google's style guide](https://google.github.io/styleguide/shellguide.html). 
ShellCheck will warn you about this most of the time and shfmt will normalise 
things.

Although Google's guide specifies to always header with `#!/bin/bash`, don't do
that. Use this:
```bash
#!/usr/bin/env bash
cd "$(dirname "$0")" || exit $?
set -eu
source ../relative/path/to/lib.sh
AR_MODULE="module name for logging"
```

For files executed everywhere like lib, install, and download: Remember that you 
might be running these on weird installations. MacOS's default bash is quite 
out of date for example.

## Structure
This repo is kind of a pain to manage since I'm bearing the weight of 
multiple rewrites and I want to keep some old stuff going. I'm also trying to 
manage both my personal computers and also servers/containers here.

```
|- extra: resources for setting up systems that i don't care to automate at the 
|  |      moment
|  |- v6-modules: modules from v6 retained for reference
|  \- v7-modules: modules from v7 retained for reference
|- hosts 
| |- server: my server
| |  \- files: my file share server
| \- desktop: these should contain *hardware specific* configurations for a 
|   |         given machine and import the modules needed
|   |- framework-13: my primary (linux) laptop 
|   |- macbook-pro-2020: a mac I remote into for MacOS exclusive apps like 
|   |                    Excentro
|   \- iphone-15: iSH alpine for my phone mostly because it's funny and having 
|                 my ssh config is nice
|- modules: reusable modules
|  \- bashrc
|     |- bashrc.sh
|     |- install.sh: portable installation script for non-nixos systems
|     |- common.nix: config def
|     \- nixos.nix: nixos module
\- nix: 
  |- lib
  |- packages: packages not in nixpkgs
  \- modules: reusable modules specific to nix
```
