# dotfiles

My personal [chezmoi](https://www.chezmoi.io/) source directory for managing my
Macbook Air, an Ubuntu VPS, a DietPi and Ubuntu VMs.

## Editing

Anything named `*.tmpl` is a template; the file it renders starts with a
`Managed by chezmoi` header naming the template it came from. Change the
template and let chezmoi write the file, or run
`chezmoi edit --apply <target>`; never edit the rendered file itself, since
the next apply overwrites it.

Two templates are symlink targets (`symlink_*.tmpl`): their content is the
path to link to, so they cannot carry the header.

