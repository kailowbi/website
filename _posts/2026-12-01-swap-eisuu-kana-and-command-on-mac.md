---
title: "Macの「英数」「かな」とcommandを入れ替えて、親指でcommandを押す【seiha式キーバインド】"
description: "JIS 配列の Mac で、スペースの横にある「英数」「かな」と command を Karabiner-Elements の Simple Modifications で入れ替える。親指キーの設定との関係と、キートップまで物理的に入れ替えた話。"
tags: [keyboard]
emoji: "🔄"
---

JIS配列のMacは、スペースのすぐ左が「英数」、すぐ右が「かな」で、`command`はその外側にある。コピーも保存もタブの切り替えも`command`なのに、一日中押すキーのほうが親指から遠い。

なので、「英数」「かな」と`command`を入れ替えて、`command`をスペースのすぐ横に持ってきた。ついでに、MacBookとMagic Keyboardのキートップも物理的に入れ替えている。

[「seiha式キーバインド」の考え方]({% post_url 2026-11-22-keybindings-that-keep-hands-on-home-row %})の最後で「別の記事で」と書いた話。

## 入れ替えたあとの配置

| 物理的な位置 | もとのキー | 入れ替えたあと |
|---|---|---|
| スペースのすぐ左 | 英数 | 左`command` |
| スペースのすぐ右 | かな | 右`command` |
| その外側（左） | 左`command` | 英数 |
| その外側（右） | 右`command` | かな |

親指をスペースから少し横にずらすだけで`command`に届く。`command` + `c`のようなショートカットを押すとき、親指を曲げてスペースの向こう側まで伸ばさなくていい。

## Karabinerの設定：Simple Modificationsでやる

入れ替えは、Karabiner-Elementsの「Simple Modifications」で設定している。

1. Karabiner-Elementsの設定を開き、「Simple Modifications」を選ぶ
2. 上のデバイスの一覧から、入れ替えたいキーボードを選ぶ
3. 「Add item」で、次の4つを追加する

| From key | To key |
|---|---|
| `japanese_eisuu`（英数） | `left_command` |
| `left_command` | `japanese_eisuu`（英数） |
| `japanese_kana`（かな） | `right_command` |
| `right_command` | `japanese_kana`（かな） |

片方向だけだと`command`が2つになって英数が消えるので、行きと帰りの両方を書いて入れ替えにする。

設定ファイル（`~/.config/karabiner/karabiner.json`）では、デバイスごとに次のような形で入る。

```json
"simple_modifications": [
  { "from": { "key_code": "japanese_eisuu" }, "to": [{ "key_code": "left_command" }] },
  { "from": { "key_code": "left_command" }, "to": [{ "key_code": "japanese_eisuu" }] },
  { "from": { "key_code": "japanese_kana" }, "to": [{ "key_code": "right_command" }] },
  { "from": { "key_code": "right_command" }, "to": [{ "key_code": "japanese_kana" }] }
]
```

これまでの設定編と違って、ワンクリックで読み込めるリンクは用意していない。Karabinerの読み込みリンクで入れられるのはComplex Modificationsのルールだけで、Simple Modificationsは画面から追加する。

### なぜComplex Modificationsではないのか

[親指キーの設定編]({% post_url 2026-11-23-karabiner-command-tap-to-enter-backspace %})で書いた「左`command`の単押しでEnter」は、Complex Modificationsのルールになっている。入れ替えをSimple Modificationsにしておくと、この2つがちょうどよくつながる。

Karabinerは、キーの入力をSimple Modifications → Complex Modificationsの順に処理する（[公式ドキュメント](https://karabiner-elements.pqrs.org/docs/manual/misc/event-modification-chaining/)）。なので、スペースの左のキー（刻印は英数）を押すと、まずSimple Modificationsで左`command`に変わり、次にComplex Modificationsの親指キーのルールにかかって、単押しならEnterになる。

結果として、スペースのすぐ左のキーが「押しながらで`command`、ポンと押すとEnter」になる。EnterとBackspaceが親指の一番近くに来るのは、この入れ替えがあるから。

入れ替えもComplex Modificationsで書くと、Complex Modificationsのルールが出したキーは、もう一度Complex Modificationsのルールにはかからない。親指キーのルールが効かなくなるので、入れ替えはSimple Modificationsのほうに置いている。

### キーボードごとに設定する

Simple Modificationsはデバイスごとの設定なので、MacBook本体のキーボードとMagic Keyboardで、それぞれ同じ4つを登録している。新しいキーボードをつないだら、そのキーボードの分も追加する。

## 入力の切り替えはどうしているか

「英数」「かな」は`command`のもとの位置、スペースから1つ外側に移った。入力の切り替えは、このキーを押すこともあるし、[controlレイヤー]({% post_url 2026-12-01-karabiner-control-layer-arrow-keys %})の`control` + `u` / `o`で切り替えることもある。両方を使っている。

## キートップも入れ替えた

設定だけ入れ替えると、刻印と動きがずれる。「英数」と書いてあるキーが`command`で、`command`と書いてあるキーが英数。押す分には指が覚えるけど、刻印と動きは合わせておきたかった。

なので、MacBookとMagic Keyboardのキートップを外して、物理的に入れ替えた。ほかの人がやっているのを参考にした。壊しそうで正直少し怖かったけど、どうしても入れ替えたくてやった。

使い勝手は、実はほとんど変わっていない。キーボードを見ずに打っているので、刻印がどうであれ指は同じ場所を押す。変わったのは見た目で、刻印と動きがそろってきれいになった。それだけだけど、やってみてよかった。

キーの入れ替えをしている人には、キートップまで入れ替えるのをすすめたい。ただ、キートップの外し方は機種で違うので、やるなら自分の機種の手順を調べてからにしてほしい。
