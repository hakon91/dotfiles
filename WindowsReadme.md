# How to use setup.ps1 to setup a fresh install of Windows

Note: I do most of my work on Linux, so this does not do a lot.

## Before running script

1. Install git
2. Make sure that winget is installed (I think it comes with all win 11 installations)

## Close the repository

Create the following folder structure `C:\code\personal`. Move into that folder
and run `git clone git@github.com:hakon91/dotfiles.git`

Note: Other folder structures probably work, but I won't guarantee anything.

## Run the script

If you have set the powershell execution policy to RemoteSigned then you can
open powershell as admin and run the script from the dotfiles folder. Otherwise
you can open cmd as admin, go to the dotfiles folder and run
`powershell -ExecutionPolicy Bypass -File setup.ps1`
