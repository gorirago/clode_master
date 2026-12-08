# 設計資料（サンプル）

CLAUDE.md から `@docs/architecture.md` で参照されています。

## 全体構成

- フロントエンド: Next.js（src/app）
- API: Next.js の Route Handlers（src/app/api）
- データベース: PostgreSQL

## 主な画面

| 画面 | パス | 説明 |
|------|------|------|
| トップ | `/` | ダッシュボード |
| 一覧 | `/items` | 登録データの一覧 |
| 詳細 | `/items/[id]` | データの詳細と編集 |
