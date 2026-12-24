# Homebrew tap for pez

Install the prebuilt pez binary and fish completions on macOS or Linux.

```sh
brew install tetzng/pez/pez
pez --version
```

For a Brewfile, use the fully qualified formula name.

```ruby
tap "tetzng/pez"
brew "tetzng/pez/pez"
```

The [pez release workflow](https://github.com/tetzng/pez/blob/main/.github/workflows/release.yml)
updates the formula for stable releases. Keep the
[formula template](https://github.com/tetzng/pez/blob/main/.github/release/pez.rb.in)
in sync with any changes here.

Pull requests and pushes to main check the formula, install the published
archive for each supported platform and test the binary and completions.
