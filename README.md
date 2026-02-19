| 項目 | 値 |
|------|-----|
| 種別 | proto |
| 状態 | wip |
| 説明 | Claude Code向けCLAUDE.md設計・スラッシュコマンド体系のOSSテンプレート |

# spec-driven-dev

コピーするだけで Claude Code が自分好みに動き始める、実証済み CLAUDE.md テンプレート集。

## クイックスタート

### 1. クローン

```bash
git clone https://github.com/（ユーザー名）/spec-driven-dev.git
cd spec-driven-dev
```

### 2. グローバル設定をコピー

```bash
cp templates/global/CLAUDE.md ~/.claude/CLAUDE.md
```

`~/.claude/CLAUDE.md` はすべてのプロジェクトに適用されるグローバル設定。
言語・コーディング規約・Git 規約などを自分に合わせて編集する。

### 3. プロジェクトにテンプレートをコピー

用途に合ったカテゴリを選ぶ:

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

### 4. スラッシュコマンドをコピー（任意）

```bash
mkdir -p ~/.claude/commands
cp templates/skills/commit.md ~/.claude/commands/commit.md
cp templates/skills/reflect.md ~/.claude/commands/reflect.md
```

コピー後、Claude Code 内で `/commit` `/reflect` と入力すると動く。

---

## ファイル構成

```
spec-driven-dev/
├── templates/
│   ├── global/
│   │   └── CLAUDE.md          # ~/.claude/CLAUDE.md 向け（全プロジェクト共通）
│   ├── project/
│   │   ├── proto/CLAUDE.md    # 検証・PoC向け
│   │   ├── prod/CLAUDE.md     # 本番サービス向け
│   │   ├── tools/CLAUDE.md    # 自動化スクリプト向け
│   │   └── knowledge/CLAUDE.md # 知識管理リポジトリ向け
│   └── skills/
│       ├── commit.md           # /commit スキル
│       ├── reflect.md          # /reflect スキル
│       └── _template.md        # 自作スキル用ブランク
└── docs/
    └── why.md                  # 設計思想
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
