# StudyNest

## アプリ概要

StudyNestは、学習内容や学習時間を記録し、学習履歴を管理できる学習記録アプリです。

日々の学習を記録・可視化することで、学習の継続やモチベーション向上を支援することを目的として開発しました。

学習時間の合計表示や検索機能を備えており、自身の学習状況を振り返ることができます。

---

## アプリURL

### 本番環境（Render）

https://study-nest-rfpw.onrender.com

---

## GitHub Repository

https://github.com/koutarou1030/study_nest

---

## ゲストログイン

ゲストログイン機能を実装しております。

ログイン画面より「ゲストログイン」を選択することで、ユーザー登録を行わずにアプリをお試しいただけます。

### ゲストユーザーで利用可能な機能

* 学習記録の作成
* 学習記録の一覧表示
* 学習記録の編集
* 学習記録の削除
* 学習時間の集計確認
* タイトル検索

---

## 開発背景

学習を継続するためには、日々の学習内容を記録し振り返ることが重要であると考えました。

しかし、学習内容を管理するツールは多機能すぎたり、入力が煩雑で継続しづらいものもあります。

そこで、

「シンプルに学習記録を残せるサービス」

をテーマにStudyNestを開発しました。

---

## 使用技術

### バックエンド

* Ruby 3.4
* Ruby on Rails 7.2

### フロントエンド

* HTML
* CSS
* Bootstrap 5

### データベース

* PostgreSQL
* Supabase

### 認証

* Devise

### インフラ

* Render

### バージョン管理

* Git
* GitHub

---

## 主な機能

### 認証機能

* ユーザー登録
* ログイン
* ログアウト
* ゲストログイン

### 学習記録機能

* 学習記録作成
* 学習記録一覧表示
* 学習記録編集
* 学習記録削除

### 検索機能

* タイトルによる検索

### 集計機能

* 学習時間合計表示

---

## 画面イメージ

### トップページ

<img width="1661" height="557" alt="image" src="https://github.com/user-attachments/assets/264df73e-830e-42ae-8b99-0a5eeed4d96e" />


### ログイン画面

<img width="320" height="560" alt="image" src="https://github.com/user-attachments/assets/6df1957e-1a5e-4bdb-85e1-d1722d35e229" />


### 学習記録一覧画面

<img width="1707" height="837" alt="image" src="https://github.com/user-attachments/assets/98b7b61d-4e44-459f-9351-c770ee1109e8" />


### 学習記録作成画面

<img width="1620" height="846" alt="image" src="https://github.com/user-attachments/assets/14f437d1-4b44-4ac4-a0bb-516ad9f949d9" />


---

## テーブル設計

### users

| Column             | Type   |
| ------------------ | ------ |
| id                 | bigint |
| email              | string |
| encrypted_password | string |

### study_logs

| Column     | Type    |
| ---------- | ------- |
| id         | bigint  |
| title      | string  |
| content    | text    |
| study_time | integer |
| studied_on | date    |
| user_id    | bigint  |

---

## ER図

```
+----------------------+
|        users         |
+----------------------+
| id                   |
| email                |
| encrypted_password   |
| created_at           |
| updated_at           |
+----------------------+
|
| 1
|
| N
+----------------------+
|      study_logs      |
+----------------------+
| id                   |
| title                |
| content              |
| study_time           |
| studied_on           |
| user_id              |
| created_at           |
| updated_at           |
+----------------------+
```

---

## 工夫した点

### Deviseを利用した認証機能

Rails標準的な認証ライブラリであるDeviseを導入し、安全なユーザー認証を実装しました。

### ゲストログイン機能

採用担当者や利用者が手軽にアプリを試せるよう、ゲストログイン機能を実装しました。

### 学習時間の自動集計

登録された学習記録から学習時間を自動集計し、合計学習時間を表示しています。

### 検索機能

タイトルによる部分一致検索を実装し、目的の学習記録を探しやすくしました。

### Render + Supabaseによる本番環境構築

RenderへのデプロイおよびSupabase(PostgreSQL)との接続を行い、本番環境で利用可能な状態にしました。

---

## 苦労した点

* Renderへのデプロイ設定
* PostgreSQLとSupabaseの接続設定
* 本番環境と開発環境の設定差異への対応
* Devise認証機能の導入

エラー発生時にはログを確認しながら原因を調査し、解決を行いました。

---

## 今後の改善予定

### カレンダー表示機能

学習履歴をカレンダー形式で表示し、学習状況を視覚的に把握できるようにする。

### グラフ表示機能

学習時間の推移やカテゴリ別学習割合をグラフ化する。

### タグ・カテゴリ機能

学習内容を分類できるようにし、検索性を向上させる。

### 学習分析機能

学習傾向や継続日数を可視化し、モチベーション向上につなげる。

---

## 作成者

koutarou1030
