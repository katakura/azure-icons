# Azure アーキテクチャアイコン V24 (PNG版)

[English README is here](README.md)

## 概要

Microsoft 公式の Azure アイコンセット（SVG形式）をダウンロードし、複数サイズの PNG 形式に変換するスクリプトです。

オリジナルの SVG ファイルは以下のリンクから入手できます：

[https://learn.microsoft.com/ja-jp/azure/architecture/icons/](https://learn.microsoft.com/ja-jp/azure/architecture/icons/)

## 前提条件

スクリプトを実行する前に、以下のツールをインストールしてください：

- `curl` — アイコンアーカイブのダウンロード
- `unzip` — アーカイブの展開
- `inkscape` — SVG から PNG への変換

Ubuntu/Debian でのインストール例：

```bash
sudo apt install curl unzip inkscape
```

## 使い方

1. このリポジトリをクローンしてスクリプトを実行します：

```bash
git clone https://github.com/katakura/azure-icons.git
cd azure-icons
bash download.sh
```

2. 変換された PNG ファイルは `icons/` ディレクトリに以下の構造で出力されます：

```
icons/
├── 64px/
│   └── <カテゴリ>/
│       └── <アイコン名>.png
├── 256px/
│   └── <カテゴリ>/
│       └── <アイコン名>.png
└── 512px/
    └── <カテゴリ>/
        └── <アイコン名>.png
```

### 出力サイズのカスタマイズ

デフォルトでは 64px、256px、512px の PNG を生成します。変更する場合は `download.sh` 内の `GENERATE_SIZE` 変数を編集してください：

```bash
GENERATE_SIZE=(64 256 512)
```

## アイコンの利用規約

Microsoft は、アーキテクチャ図、トレーニング資料、ドキュメントでのこれらのアイコンの使用を許可しています。Microsoft から明示的な許可を得ない限り、許可された用途に限りアイコンをコピー、配布、表示できます。

この利用規約に基づき、**このリポジトリでは変換後の PNG ファイルを直接公開していません**。代わりに、誰でも手軽にローカル環境で PNG アイコンを生成できるよう、変換スクリプトを公開しています。

詳細は[公式のアイコン利用規約](https://learn.microsoft.com/ja-jp/azure/architecture/icons/#icon-terms)をご確認ください。

## バージョン履歴

### V24 (2026年7月)
10個以上の新しいアイコンを追加しました。主な追加アイコン：
- Azure DocumentDB
- Azure Resiliency
- AI Gateway
- Azure DDoS カスタムポリシー
- Microsoft Foundry 関連の新規/更新アイコン10個（Foundry Models、Foundry Projects、Foundry Agent Service など）

### V23 (2025年11月)
13個の新しいアイコンを追加しました。主な追加アイコン：
- Azure Kubernetes Service (AKS) Network Policy
- Azure Local
- Azure Linux
- Azure PubSub

### V22 (2025年8月)
10個の新しいアイコンを追加しました。主な追加アイコン：
- Azure Service Groups
- Microsoft Planetary Computer Pro
- Prometheus
- Azure ポータルのハブエクスペリエンス向けアイコン

### V21 (2025年3月)
6個の新しいアイコンを追加しました。主な追加アイコン：
- SQL Database Fleet Manager
- Microsoft Engage Center (Services Hub)
- その他の非サービスアイコン

全変更履歴は[公式のアイコン更新ページ](https://learn.microsoft.com/ja-jp/azure/architecture/icons/#icon-updates)をご参照ください。
