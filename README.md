# FreeToolshed

> A lightweight, zero-ad, 100% client-side developer utility suite featuring 25+ essential tools for data transformation, encoding, validation, mathematics, and generation — with zero backend server dependencies.

FreeToolshed is a Vue 3 & Vite application providing fast, accessible, and offline-ready developer utilities. All parsing, hashing, conversion, and rendering happen strictly within your browser environment.

## 🚀 Getting Started

### Prerequisites

- **Node.js** 22.x or higher
- **pnpm** 9.0.0 or higher

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/BleckWolf25/FreeToolshed.git
   cd FreeToolshed
   ```

2. Install dependencies:

   ```bash
   pnpm install
   ```

3. Run the development server:

   ```bash
   pnpm dev
   ```

4. Open [http://localhost:5173](http://localhost:5173) with your browser to see the result.

### NixOS / Nix

The repository ships a flake that pins the exact toolchain, so NixOS users
get the same environment without touching their system configuration.
Flakes must be enabled once: on NixOS set
`nix.settings.experimental-features = [ "nix-command" "flakes" ];`, or
globally via `mkdir -p ~/.config/nix && echo "experimental-features = nix-command flakes" >> ~/.config/nix/nix.conf`.

```bash
nix develop        # pinned node + pnpm dev shell (pairs with `direnv allow`)
nix build          # builds the production site into ./result/share/freetoolshed
nix fmt            # formats the Nix files with nixfmt
```

The first `nix develop` may take a few minutes to realise the toolchain.
E2E browsers are provided by Nix (`pkgs.playwright-driver.browsers`, wired
through `PLAYWRIGHT_BROWSERS_PATH` in the dev shell) — do not run
`playwright install` on NixOS; downloaded binaries cannot resolve system
libraries there. The `@playwright/test` pin in package.json matches the
driver version of the pinned nixpkgs, so `pnpm test:e2e` works inside the
shell out of the box. `flake.lock` pins nixpkgs — update it deliberately
with `nix flake update` and commit the result.

## 📝 Available Scripts

- `pnpm dev` - Start the Vite development server
- `pnpm build` - Compile TypeScript types and build the production bundle
- `pnpm preview` - Preview the production build locally
- `pnpm lint` - Run ESLint across the codebase and auto-fix issues
- `pnpm format` - Run Prettier to format the codebase
- `pnpm test:unit` - Run unit tests using Vitest
- `pnpm test:e2e` - Run browser end-to-end tests using Playwright
- `pnpm test` - Run both unit and end-to-end tests
- `pnpm validate` - Run all linting, formatting, build, and test suites

## 🏗️ Project Structure

```zsh
FreeToolshed/
├── dist/                # Production build output (generated)
├── public/              # Static public assets
├── e2e/                 # Playwright end-to-end integration tests
├── src/
│   ├── components/      # UI components (Header, Sidebar, ToolCard, ColorPicker, etc.)
│   ├── composables/     # Reactive business logic & algorithms organized by category
│   ├── router/          # Vue Router configuration and master tools registry
│   ├── styles/          # Global CSS tokens and brutalist Workbench theme styles
│   ├── tools/           # Individual tool components categorized by domain
│   ├── utils/           # Helper functions (storage, validators, converters, etc.)
│   └── views/           # Primary application views (HomeView Pegboard Index)
├── package.json
├── tsconfig.json        # TypeScript configuration
├── vite.config.ts       # Vite build configuration
└── vitest.config.ts     # Vitest configuration
```

## 🧪 Testing

The project uses Vitest for unit tests and Playwright for browser e2e testing.

### Run Unit Tests

```bash
pnpm test:unit
```

### Run End-to-End Tests

```bash
pnpm test:e2e
```

## 🤝 Contributing

Contributions are welcome! Please read our [Contributing Guidelines](CONTRIBUTING.md) before submitting a pull request.

By participating in this project, you agree to abide by our [Code of Conduct](CODE_OF_CONDUCT.md).

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🔒 Security

For security concerns, please review our [Security Policy](SECURITY.md).

## 📧 Contact

For questions or support, please open an issue on GitHub or contact [joao.coutinho08@gmail.com](mailto:joao.coutinho08@gmail.com).

---

Built with ❤️ using Vue 3, Vite, TypeScript, and Ant Design Vue
