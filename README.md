<div align="center">
    <a href="./media/banner.svg">
        <img src="./media/banner.svg" alt="dotignore banner">
    </a>
</div>

<div align="center">

Craft `.gitignore` files from [github/gitignore](https://github.com/github/gitignore)
templates for your project.

</div>

<p align="center">
    <a href="https://crates.io/crates/dotignore">
        <img src="https://img.shields.io/crates/v/dotignore" alt="crates.io">
    </a>
    &nbsp;
    <a href="https://github.com/d-daemon/dotignore/actions/workflows/ci.yml">
        <img src="https://github.com/d-daemon/dotignore/actions/workflows/ci.yml/badge.svg" alt="CI">
    </a>
    &nbsp;
    <a href="https://github.com/d-daemon/dotignore/blob/main/LICENSE-MIT">
        <img src="https://img.shields.io/badge/license-MIT%20or%20Apache--2.0-blue" alt="License">
    </a>
</p>

<p align="center">
  <a href="https://d-daemon.github.io/dotignore/">
    Documentation
  </a>
  ·
  <a href="https://d-daemon.github.io/dotignore/installation.html">
    Installation
  </a>
  ·
  <a href="https://d-daemon.github.io/dotignore/configuration.html">
    Configuration
  </a>

</p>

<div align="center">
<img
    src="./media/create-gitignore.gif"
    alt="dotignore demo"
/>
</div>

## Features

- **Works offline.** The templates are built into the binary.
- **Keeps your lines.** Each template goes in a marked section;
  running `ign` again refreshes only that section.
- **Bundles.** Name the set you add to every project, then add it in one word.
- **Current, on your terms.** Templates refresh weekly, less often, only when
  you ask, or never.

## Install

### Curl

Installs `ign` in `~/.local/bin`.

```sh
curl -fsSL https://raw.githubusercontent.com/d-daemon/dotignore/main/install.sh | sh
```

### Cargo

```sh
cargo install dotignore --locked
```

### Homebrew

```sh
brew install d-daemon/tap/dotignore
```

### Mise

```sh
mise use -g github:d-daemon/dotignore
```

Binaries for macOS, Linux and Windows are on the
[releases page](https://github.com/d-daemon/dotignore/releases). See
[Installation](https://d-daemon.github.io/dotignore/installation.html) to
verify a download.

## Usage

### Basic usage

```sh
# ign <template>
ign agents python jupyter # create or updates all templates to .gitignore
```

### Examples

```sh
ign python macos          # create or update ./.gitignore
ign --dry-run node        # show the change without writing it
ign -p global:vim         # print only
ign -g macos              # Git's global excludes file
ign search jet            # find templates
ign update                # fetch the latest templates
```

Add `--append` to update an existing file without being asked.

### Bundles and aliases

Create bundles and aliases for commonly used templates.

```sh
ign config set bundles.desktop windows macos linux vscode intellij
ign config set aliases.tf Terraform

# Adds the "desktop" bundle, terraform, and python to .gitignore
ign desktop tf python
```

Settings live in `~/.config/dotignore/config.toml`. See
[Configuration](https://d-daemon.github.io/dotignore/configuration.html).

## Contributing

Bug reports and pull requests are welcome. Run `cargo test` before sending one. See
[Contributing and releasing](https://d-daemon.github.io/dotignore/contributing.html).

Template content comes from [github/gitignore](https://github.com/github/gitignore), so send changes to
templates there.

## License

Licensed under either [MIT](LICENSE-MIT) or [Apache-2.0](LICENSE-APACHE), at your option.

The templates from github/gitignore are released under
[CC0-1.0](https://github.com/github/gitignore/blob/main/LICENSE).

Unless you say otherwise, any contribution you submit for inclusion is licensed as above, with no extra terms.
