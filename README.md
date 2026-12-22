# AI Summary Buttons

[![WordPress Plugin Version](https://img.shields.io/badge/version-2.5.2-blue.svg)](https://github.com/Rayamit1010/ai-summary-buttons/releases)
[![WordPress](https://img.shields.io/badge/WordPress-5.0%2B-blue.svg)](https://wordpress.org/)
[![PHP](https://img.shields.io/badge/PHP-7.4%2B-purple.svg)](https://php.net/)
[![License](https://img.shields.io/badge/license-GPL%20v2-green.svg)](https://www.gnu.org/licenses/gpl-2.0.html)

Add beautiful AI-powered summary buttons to your WordPress site. Connect readers with ChatGPT, Claude, Gemini, Perplexity, and Grok for instant content summaries.

## 🌟 Features

- **5 AI Services** - ChatGPT, Claude, Gemini, Perplexity, and Grok
- **Full Customization** - Colors, logos, labels, and positioning
- **Official Branding** - Authentic logos for all AI services
- **Multiple Integration Methods** - Shortcode, auto-insert, Elementor widget
- **Responsive Design** - Beautiful on all devices
- **Lightweight** - Optimized performance
- **No API Keys Required** - Simple link-based integration
- **Privacy Focused** - Optional tracking is disabled by default (opt-in only)

## 🚀 Quick Start

### Installation

1. Download the latest release from [Releases](https://github.com/Rayamit1010/ai-summary-buttons/releases)
2. Upload to WordPress: `Plugins → Add New → Upload Plugin`
3. Activate the plugin
4. Go to `AI Buttons → Customize Buttons` to configure

### Basic Usage

```php
[ai_summary_buttons]
```

With custom label:
```php
[ai_summary_buttons label="Summarize with AI:"]
```

Specific buttons only:
```php
[ai_summary_buttons buttons="chatgpt,claude,gemini"]
```

## 🤖 Supported AI Services

| Service | Description |
|---------|-------------|
| **ChatGPT** | OpenAI's conversational AI |
| **Claude** | Anthropic's advanced AI assistant |
| **Gemini** | Google's multimodal AI |
| **Perplexity** | AI-powered search engine |
| **Grok** | X.AI's real-time AI |

## 🛠️ Development

- Code style: 4-space indentation (see `.editorconfig`); PHP must stay compatible with 7.4, the minimum in `readme.txt`.
- CI checks every PHP file's syntax on PHP 7.4, 8.1, 8.2 and 8.3, and runs `scripts/check-version.sh`: the plugin header `Version`, `AISB_VERSION` and `readme.txt`'s Stable tag must all be set and equal.

### Releasing

1. Set the same number in all three places: `Version:` and `define('AISB_VERSION', ...)` in `ai-summary-buttons.php`, and `Stable tag:` in `readme.txt`. Check with `bash scripts/check-version.sh`.
2. Merge to `main` and wait for CI on `main` to pass.
3. Tag the merged commit on `main`, not your local branch: `git fetch origin && git tag v2.5.3 origin/main && git push origin v2.5.3`.
4. The Release workflow publishes only if the tag matches all three version numbers, the commit is on `main`, CI passed for it, and the tag still points at it when the zip is ready. It then attaches `ai-summary-buttons-2.5.3.zip` to the release.

## 📝 License

This project is licensed under the GPL v2 or later - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Amit Ray**
- GitHub: [@Rayamit1010](https://github.com/Rayamit1010)

## 💬 Support

- **Issues:** [GitHub Issues](https://github.com/Rayamit1010/ai-summary-buttons/issues)
- **Documentation:** [Full Documentation](https://github.com/Rayamit1010/ai-summary-buttons/wiki)

---

Made with ❤️ by [Amit Ray](https://github.com/Rayamit1010)
