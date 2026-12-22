# Liftoff

[![CI](https://ci.codeberg.org/api/badges/17661/status.svg?branch=main)](https://ci.codeberg.org/repos/17661)
[![Renovate](https://img.shields.io/badge/renovate-enabled-brightgreen?logo=renovatebot)](https://codeberg.org/head1328/hugo-liftoff/issues/22)
[![Hugo](https://img.shields.io/badge/hugo-0.156%2B-ff4088?logo=hugo)](https://gohugo.io)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

A Hugo theme for product landing pages, docs, articles and showcase
sites. Dark-first, with a code-first hero.

![Liftoff](https://codeberg.org/head1328/hugo-liftoff/raw/branch/main/images/tn.png)

[Demo and documentation](https://hugo-liftoff.kevinhorst.de)

## Requirements

- Hugo extended 0.156.0 or newer
- Go and Git, for Hugo Modules

## Use

As a Hugo Module:

```bash
hugo mod init example.com/mysite
```

```toml
# hugo.toml
[module]
  [[module.imports]]
    path = "codeberg.org/head1328/hugo-liftoff"
```

```bash
hugo mod get codeberg.org/head1328/hugo-liftoff
```

As a Git submodule:

```bash
git submodule add https://codeberg.org/head1328/hugo-liftoff.git themes/liftoff
```

```toml
# hugo.toml
theme = "liftoff"
```

Configuration, shortcodes and blueprints are documented on the
[demo site](https://hugo-liftoff.kevinhorst.de/en/docs/).

## Features

- Sections: landing, docs, articles, blueprints
- Shortcodes for hero, tabs, steps, feature grids, pricing, banners,
  carousels and more; callouts and code blocks via render hooks
- Five accent presets, light and dark mode, design tokens as CSS
  custom properties
- German and English i18n
- Iconify icons inlined at build time
- Announcement bar and funding links via site params

## Development

`exampleSite/` is the demo site and the theme documentation. Clone
into a directory named `liftoff`, because `--themesDir` resolves the
theme by directory name. The repository ships a devcontainer with all
tools.

```bash
git clone https://codeberg.org/head1328/hugo-liftoff.git liftoff
```

```bash
make serve
```

| Target       | Action                                        |
| ------------ | --------------------------------------------- |
| `make serve` | Demo site with live reload on port 1313       |
| `make build` | Build the demo site into `exampleSite/public` |
| `make lint`  | Run all pre-commit hooks on all files         |
| `make clean` | Remove build output                           |

## License

MIT, see [LICENSE](./LICENSE). Authors in [AUTHORS](./AUTHORS).
The bundled Fira Code font is licensed under the SIL Open Font License
1.1, see [static/fonts/OFL.txt](./static/fonts/OFL.txt).
