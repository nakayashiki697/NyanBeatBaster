# Nyan Beat Baster

リズムゲームとシューティングゲームを組み合わせた、Processing製のインタラクティブゲームです。

音楽のリズムに合わせて背景や敵が動く中、猫のキャラクターを上下に操作し、迫ってくる惑星を撃ち落としながら高得点を目指します。Arduinoを使ったコイン型のタッチ入力デバイスにも対応しており、展示や発表で実際に触って遊べる作品として制作しました。

## Demo

[プレイ動画を見る](https://youtu.be/m81mnjTZTkc)

## Features

- リズムに合わせて動く敵と背景演出
- 惑星を撃ち落とすシューティングゲーム要素
- EASY / NORMAL / HARD の3段階難易度
- HP、スコア、ハイスコア表示
- ドーナツ取得によるHP回復
- ファイル入出力によるハイスコア保存
- キーボード操作とArduino入力の両対応
- ProcessingとArduinoのシリアル通信

## Tech Stack

- Processing
- Java
- Arduino
- Processing Serial Library
- Minim
- FFT音声解析
- ファイル入出力
- フィジカルコンピューティング

## How to Play

| 操作 | キーボード | Arduino入力 |
| --- | --- | --- |
| 決定 | Enter | `E` |
| 弾を撃つ | S | `E` |
| 上に移動 | ↑ | `U` |
| 下に移動 | ↓ | `D` |
| 難易度選択 | ↑ / ↓ | `U` / `D` |

## Game Rules

1. タイトル画面でEnterを押すと難易度選択画面に進みます。
2. EASY / NORMAL / HARD から難易度を選択します。
3. ステージ中は猫を上下に動かし、弾で敵の惑星を撃ち落とします。
4. 敵に弾を当てるとスコアが100増えます。
5. 敵にぶつかるとHPが25減ります。
6. ドーナツを取るとHPが5回復します。
7. HPが0になるとゲームオーバー、最後まで生き残るとゲームクリアです。

## Setup

### Processing

1. Processingをインストールします。
2. Processingのライブラリマネージャーから `Minim` を追加します。
3. このリポジトリをクローンします。
4. `Nyan_Beat_Baster_fin.pde` をProcessingで開きます。
5. Arduinoコントローラを使う場合は、先にArduinoをPCへ接続します。
6. Processingの実行ボタンを押します。

```bash
git clone https://github.com/nakayashiki697/NyanBeatBaster.git
```

### Arduino

Arduino側のプログラムは `NBB_physical/NBB_physical.ino` にあります。

1. Arduino IDEで `NBB_physical.ino` を開きます。
2. Arduinoへ書き込みます。
3. Processing側のプログラムを起動します。

Processing側ではシリアルポートとして `Serial.list()[0]` を使用しています。複数のシリアル機器を接続している場合は、環境に合わせてポートの指定を変更してください。

## Project Structure

```text
.
├── Nyan_Beat_Baster_fin.pde   # メイン処理
├── drawStage.pde              # ステージ描画、当たり判定、スコア管理
├── drawBack.pde               # 音楽に連動した背景描画
├── drawCat.pde                # プレイヤーキャラクターとHP表示
├── drawMenu.pde               # 難易度選択画面
├── drawTitle.pde              # タイトル画面
├── music.pde                  # BGM管理
├── effect.pde                 # 効果音管理
├── Enemy.pde                  # 敵クラス
├── Recovery.pde               # 回復アイテムクラス
├── gun.pde                    # 弾クラス
├── Stage.pde                  # ステージ要素の基底クラス
├── count.txt                  # ハイスコア保存
├── data/                      # 画像・音声素材
└── NBB_physical/
    └── NBB_physical.ino       # Arduino入力デバイス用プログラム
```

## Implementation Notes

### 音楽に連動した演出

Minimで音声ファイルを再生し、FFTや音量情報を利用して背景の放射状エフェクトや敵の移動量を変化させています。音楽をただ流すだけではなく、画面上の動きと結びつけることで、リズムゲームらしい体験を作りました。

### ProcessingとArduinoの連携

Arduino側では入力状態を読み取り、Processingへ `U`、`D`、`E` の文字をシリアル通信で送信しています。Processing側では受け取った文字に応じて、難易度選択、プレイヤー移動、弾の発射を行います。

### ハイスコア保存

ゲームクリア時に現在のスコアがハイスコアを超えていれば、`count.txt` に保存します。次回起動時にはこのファイルを読み込み、ハイスコアとして表示します。

## What I Learned

- Processingでの画面遷移、描画、当たり判定の実装
- 音声解析を使ったインタラクティブな演出
- ArduinoとProcessingを組み合わせた入力デバイス制作
- ファイル入出力によるデータ保存
- ゲームをクラスに分けて管理する設計の重要性

## Credits

チーム制作: Scissors  
制作: 長谷川惺也 / 中屋敷大 / 徳永弥海
