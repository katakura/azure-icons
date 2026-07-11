# Azure architecture icons V24 (png version)

[日本語版 README はこちら](README-ja.md)

## Introduction

This is a script that downloads Microsoft's official Azure icon set (SVG) and converts them to PNG format in multiple sizes.

The original SVG files are available at the following link:

[https://learn.microsoft.com/en-us/azure/architecture/icons/](https://learn.microsoft.com/en-us/azure/architecture/icons/)

## Prerequisites

The following tools must be installed before running the script:

- `curl` — for downloading the icon archive
- `unzip` — for extracting the archive
- `inkscape` — for converting SVG to PNG

Example installation on Ubuntu/Debian:

```bash
sudo apt install curl unzip inkscape
```

## How to Use

1. Clone this repository and run the script:

```bash
git clone https://github.com/katakura/azure-icons.git
cd azure-icons
bash download.sh
```

2. The converted PNG files are output to the `icons/` directory with the following structure:

```
icons/
├── 64px/
│   └── <category>/
│       └── <icon_name>.png
├── 256px/
│   └── <category>/
│       └── <icon_name>.png
└── 512px/
    └── <category>/
        └── <icon_name>.png
```

### Customizing Output Sizes

By default, the script generates icons in 64px, 256px, and 512px. To change the sizes, edit the `GENERATE_SIZE` variable in `download.sh`:

```bash
GENERATE_SIZE=(64 256 512)
```

## Icon Terms

Microsoft permits the use of these icons in architectural diagrams, training materials, and documentation. You may copy, distribute, and display the icons only for permitted use unless explicit permission is granted by Microsoft.

Due to these terms, **this repository does not include or publish the converted PNG files directly**. Instead, we provide this conversion script so that anyone can easily generate the PNG icons locally on their own machine.

See the [official icon terms](https://learn.microsoft.com/en-us/azure/architecture/icons/#icon-terms) for details.

## Version History

### V24 (July 2026)
Added 10+ new icons, including:
- Azure DocumentDB
- Azure Resiliency
- AI Gateway
- Azure DDoS custom policies
- 10 new/updated Microsoft Foundry icons (Foundry Models, Foundry Projects, Foundry Agent Service)

### V23 (November 2025)
Added 13 new icons, including:
- Azure Kubernetes Service (AKS) Network Policy
- Azure Local
- Azure Linux
- Azure PubSub

### V22 (August 2025)
Added 10 new icons, including:
- Azure Service Groups
- Microsoft Planetary Computer Pro
- Prometheus
- Several icons for Azure portal hub experiences

### V21 (March 2025)
Added 6 new icons, including:
- SQL Database Fleet Manager
- Microsoft Engage Center (Services Hub)
- Several non-service icons

See the [official icon updates page](https://learn.microsoft.com/en-us/azure/architecture/icons/#icon-updates) for the full changelog.
