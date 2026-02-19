| 項目 | 値 |
|------|-----|
| 種別 | proto |
| 状態 | wip |
| 説明 | Claude Code向けCLAUDE.md設計・スラッシュコマンド体系のOSSテンプレート |

# spec-driven-dev

コピーするだけで Claude Code が自分好みに動き始める、実証済み CLAUDE.md テンプレート集。

## クイックスタート

```bash
git clone https://github.com/（ユーザー名）/spec-driven-dev.git
cd spec-driven-dev
./setup.sh
```

`setup.sh` が以下を自動で行う:
- `templates/global/CLAUDE.md` → `~/.claude/CLAUDE.md` にコピー
- `.claude/commands/` のスキルを `~/.claude/commands/` にコピー

完了後、`claude` を起動すれば `/commit` `/reflect` がすぐ動く。

---

## プロジェクトテンプレートを使う

新しいプロジェクトを始めるとき、用途に合ったテンプレートをコピーする:

```bash
# 検証・PoC（壊していい）
cp templates/project/proto/CLAUDE.md ~/dev/proto/your-project/CLAUDE.md

# 本番サービス（外部ユーザーあり）
cp templates/project/prod/CLAUDE.md ~/dev/prod/your-project/CLAUDE.md

# 自分用スクリプト・自動化
cp templates/project/tools/CLAUDE.md ~/dev/tools/your-tool/CLAUDE.md

# 知識管理リポジトリ
cp templates/project/knowledge/CLAUDE.md ~/knowledge/CLAUDE.md
```

---

## ファイル構成

```
spec-driven-dev/
├── setup.sh                         # セットアップスクリプト（最初に1回実行）
├── .claude/commands/                # スラッシュコマンド（クローン直後から動く）
│   ├── commit.md                    # /commit
│   ├── reflect.md                   # /reflect
│   └── _template.md                 # 自作スキル用ブランク
├── templates/
│   ├── global/
│   │   └── CLAUDE.md               # ~/.claude/CLAUDE.md 向け（全プロジェクト共通）
│   └── project/
│       ├── proto/CLAUDE.md          # 検証・PoC向け
│       ├── prod/CLAUDE.md           # 本番サービス向け
│       ├── tools/CLAUDE.md          # 自動化スクリプト向け
│       └── knowledge/CLAUDE.md      # 知識管理リポジトリ向け
└── docs/
    └── why.md                       # 設計思想
```

## カテゴリの使い分け

| カテゴリ | いつ使うか | 特徴 |
|---------|-----------|------|
| `global` | 全プロジェクト共通の設定 | 言語・規約・Git ルール |
| `proto` | 検証・PoC | 速さ優先。壊していい |
| `prod` | 本番サービス | セキュリティ・デプロイ手順あり |
| `tools` | 自分用スクリプト | 引数仕様・cron 設定あり |
| `knowledge` | 日記・メモ管理 | コードなし。スキル一覧中心 |

## 設計思想

→ [docs/why.md](docs/why.md) を読む

## ライセンス

MIT
