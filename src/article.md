---
title: "A demonstration of containerization in a workflow for writing in Markdown and rendering to PDFs"
author: "Thomas Hanssen Rambø"
lang: "en-US"
bibliography: "bibliography.yaml"
csl: "https://raw.githubusercontent.com/citation-style-language/styles/refs/heads/master/chicago-author-date.csl"
---

# Usage

Write in markdown ([GitHub Flavored Markdown](https://github.github.com/gfm/) works! [@gfm]). Run the following command to convert your source files to PDFs:

```shell
docker buildx build --output type=local,dest=build .
```

\clearpage
# References

::: {#refs}
:::
