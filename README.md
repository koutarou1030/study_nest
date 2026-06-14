# StudyNest

## アプリ概要

StudyNestは学習内容を記録し、学習時間を可視化する学習記録アプリです。

学習を継続するためには日々の記録が重要だと考え、学習履歴を管理できるサービスとして開発しました。

---

## 使用技術

* Ruby 3.4
* Ruby on Rails 7.2
* PostgreSQL
* Devise
* Git
* GitHub

---

## 主な機能

### 認証機能

* ユーザー登録
* ログイン
* ログアウト

### 学習記録機能

* 学習記録作成
* 学習記録一覧表示
* 学習記録編集
* 学習記録削除

### 集計機能

* 学習時間合計表示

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

User

↓

has_many

↓

StudyLog

StudyLog

↓

belongs_to

↓

User

---

## 今後の実装予定

* ゲストログイン機能
* 検索機能
* Bootstrap導入
* レスポンシブ対応
* Renderデプロイ

---

## 作成者

koutarou1030

## ER図

## ER図

```text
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
|     study_logs       |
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
