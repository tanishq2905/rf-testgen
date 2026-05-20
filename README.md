# RF TestGen 🤖

An AI-powered Robot Framework test case generator. Describe your test in plain English — get production-ready `.robot` code instantly, powered by Claude.

![RF TestGen Screenshot](docs/screenshot.png)

## ✨ Features

- **Plain English → Robot Framework** — no syntax knowledge needed to get started
- **Syntax highlighted output** — colour-coded sections, keywords, and variables
- **Multiple browsers** — Chrome, Firefox, Edge
- **Smart wait strategies** — explicit waits, implicit waits, or basic Sleep
- **Built-in examples** — one-click example scenarios to get started fast
- **One-click copy** — paste straight into your project

## 🚀 Getting Started

### Option 1 — Open directly in browser (no install)

Just open `src/index.html` in Chrome or Firefox. No server needed.

```bash
git clone https://github.com/YOUR_USERNAME/rf-testgen.git
cd rf-testgen
open src/index.html        # macOS
start src/index.html       # Windows
xdg-open src/index.html    # Linux
```

### Option 2 — Serve locally

```bash
cd rf-testgen
python -m http.server 8080
# then open http://localhost:8080/src
```

## 🔑 API Key Setup

1. Sign up at [console.anthropic.com](https://console.anthropic.com)
2. Go to **API Keys** and create a new key
3. Paste it into the **API Key** field in the app

> ⚠️ Your API key is never stored or sent anywhere except directly to Anthropic's API from your browser.

## 📖 Usage

1. Enter your Anthropic API key
2. Describe your test scenario in plain English
3. Choose your browser and wait strategy
4. Click **Generate Test Case** (or press `Ctrl+Enter`)
5. Copy the generated `.robot` code into your project

### Example prompts

```
Open Google, search for "Robot Framework", click the first result,
and verify the page title contains Robot Framework.
```

```
Go to https://the-internet.herokuapp.com/login, log in with
username tomsmith and password SuperSecretPassword!, verify
the success message appears, then log out.
```

```
Open ChatGPT, wait for the page to load, type "What is
automation testing?", press Enter, and wait for a response.
```

## 🗂️ Project Structure

```
rf-testgen/
├── src/
│   └── index.html        # Main app (self-contained, no dependencies)
├── examples/
│   ├── google_search.robot
│   ├── login_test.robot
│   └── form_submission.robot
├── docs/
│   └── screenshot.png
├── .gitignore
├── LICENSE
└── README.md
```

## 🧪 Example Output

Given the prompt *"Open Google and search for automation testing"*, the tool generates:

```robot
*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BROWSER}        chrome
${URL}            https://www.google.com
${SEARCH_TERM}    automation testing

*** Test Cases ***
Search On Google
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    name:q    timeout=10s
    Input Text    name:q    ${SEARCH_TERM}
    Press Keys    name:q    ENTER
    Wait Until Element Is Visible    id=search    timeout=10s
    Close Browser
```

## 🛠️ Running Generated Tests

Install the required libraries first:

```bash
pip install robotframework
pip install robotframework-seleniumlibrary
```

Download the matching [ChromeDriver](https://chromedriver.chromium.org/) for your Chrome version, then run:

```bash
robot your_test.robot
```

## 🤝 Contributing

Pull requests are welcome! Some ideas for contributions:

- [ ] Add support for Playwright library
- [ ] Export as `.robot` file download
- [ ] Test history / saved generations
- [ ] Page Object Model output option
- [ ] Dark/light theme toggle

## 📄 License

MIT — see [LICENSE](LICENSE)

---

Built with ❤️ using [Claude](https://claude.ai) by Anthropic
