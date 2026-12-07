# docfx-action
> [!NOTE]
> This project is currently not actively maintained. If you've got patches, we'd be happy to accept them.
>
> **We recommend using the fork by NUnit**, which fixes a lot of stuff:
https://github.com/NUnit/docfx-action

A GitHub action to run [DocFX](https://dotnet.github.io/docfx/) and generate a documentation site.

## Usage
```yaml
jobs:
  docs:
    runs-on: ubuntu-latest
    permissions:
      pages: write
      id-token: write
    environment:
      name: github-pages
      url: ${{ steps.deployment.outputs.page_url }}
    steps:
    - uses: actions/checkout@v7
    # ...
    - uses: nikeee/docfx-action@v2
      name: Build Documentation
      with:
        args: path/to/your/docfx.json

    # Publish generated site using GitHub Pages
    - uses: actions/upload-pages-artifact@v5
      with:
        path: path/to/your/_site # docfx's default output directory is _site, next to docfx.json
    - uses: actions/deploy-pages@v5
      id: deployment
```

In general, to run `docfx <something>`, you can use:
```yaml
    - uses: nikeee/docfx-action@v2
      with:
        args: <something>
```
