# IbzanHyena Tap

Homebrew formulae for:

| Formula            | Command            | Description                                                      |
|--------------------|--------------------|------------------------------------------------------------------|
| `stickerplaner`    | `StickerPlaner`    | Crop images to their content and resize them into 512px stickers |
| `gridstickermaker` | `GridStickerMaker` | Slice an image into a grid of Telegram stickers                  |

## Installation

```sh
brew install ibzanhyena/tap/stickerplaner
brew install ibzanhyena/tap/gridstickermaker
```

Or:

```sh
brew tap ibzanhyena/tap
brew trust ibzanhyena/tap
brew install stickerplaner gridstickermaker
```

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "ibzanhyena/tap", trusted: true
brew "ibzanhyena/tap/stickerplaner"
brew "ibzanhyena/tap/gridstickermaker"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
