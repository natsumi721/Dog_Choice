# 🐕 DogChoice

## 📖 概要
DogChoiceは、犬の品種を楽しく学べるクイズアプリです。
様々な犬種の写真を見ながら、名前を当てるクイズに挑戦できます。

## 🌐 URL
https://dogchoice.fly.dev/

## ✨ 主な機能
- 🎲 **ランダムクイズ**: ランダムに出題される犬種クイズ
- ✅ **正解判定**: 即座に正解・不正解を判定
- 📱 **レスポンシブ**: スマホでも快適に操作可能
- 🎨 **シンプルUI**: 直感的で使いやすいデザイン

## 🛠 使用技術
### バックエンド
- Ruby 3.2.2
- Ruby on Rails 7.1.2
- PostgreSQL

### インフラ
- Docker
- Fly.io

### その他
- Git / GitHub

## 📸 デモ
### トップページ
(ここにスクリーンショットを追加予定)

### クイズ画面
(ここにスクリーンショットを追加予定)

## 💡 工夫した点
### 1. レスポンシブデザイン
スマホでも快適に操作できるよう、レスポンシブデザインを採用しました。

### 2. シンプルなUI
直感的に操作できるよう、シンプルなUIを心がけました。

### 3. Fly.ioでのデプロイ
本番環境にデプロイすることで、誰でもアクセスできるようにしました。

## 🚀 今後の展望
- ユーザー登録・ログイン機能の追加
- スコア機能の実装
- 難易度選択機能の追加
- お気に入り機能の実装

## 🔧 セットアップ方法
```bash
# リポジトリをクローン
git clone https://github.com/あなたのユーザー名/DogChoice.git

# ディレクトリに移動
cd DogChoice

# Dockerコンテナを起動
docker compose up

# データベースを作成
docker compose exec web rails db:create

# マイグレーションを実行
docker compose exec web rails db:migrate

# シードデータを投入
docker compose exec web rails db:seed