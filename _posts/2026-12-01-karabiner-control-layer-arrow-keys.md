---
title: "controlを押しながらIJKLで矢印にするKarabiner設定【seiha式キーバインド 設定編2】"
description: "control + I / J / K / L で矢印、P / ; で PageUp / PageDown、U / O で英数 / かな、左 command で Esc にする Karabiner-Elements の設定。ワンクリックで読み込める JSON と、各設定の意味を書く。"
tags: [keyboard]
emoji: "🕹️"
---

`control`を押しているあいだ、右手の`i` / `j` / `k` / `l`が矢印になる。カーソルを1文字動かすたびに右手を右下の矢印キーまで持っていく必要がなくなって、文字を打つ手がホームポジションから動かない。

[「seiha式キーバインド」の考え方]({% post_url 2026-11-22-keybindings-that-keep-hands-on-home-row %})で書いた配置のうち、この記事ではcontrolレイヤーの設定を書く。[親指キーの設定編]({% post_url 2026-11-23-karabiner-command-tap-to-enter-backspace %})の続き。

controlレイヤーには、アプリの中での操作と、文字入力まわりを集めている。

| キー | 動き |
|---|---|
| `control` + `i` / `j` / `k` / `l` | 上 / 左 / 下 / 右の矢印 |
| `control` + `p` / `;` | PageUp / PageDown |
| `control` + `a` / `e` | 行頭 / 行末（macOS標準のまま） |
| `control` + `u` / `o` | 英数 / かな |
| `control` + `q` / `w` | 戻る / 進む |
| `control` + 左`command` | Esc |
| `control` + `y` | カタカナに変換 |

## とりあえず試したい人向け

Karabiner-Elementsが入っていれば、下のリンクから読み込める。

**[Karabiner-Elementsに読み込む](karabiner://karabiner/assets/complex_modifications/import?url={{ "/assets/files/karabiner-control-layer-arrow-keys/seiha-control-layer.json" | absolute_url | url_encode }})**

1. リンクを押すとKarabiner-Elementsが開き、読み込むか聞かれるので「Import」を押す
2. 「Complex Modifications」の画面で、使いたいルールの「Enable」を押す

表の行ごとにルールを分けてあるので、矢印だけ試すこともできる。

リンクが開かない場合は、JSONをダウンロードして`~/.config/karabiner/assets/complex_modifications/`に置けば、同じ画面の「Add predefined rule」から選べる。

[seiha-control-layer.json をダウンロード](/assets/files/karabiner-control-layer-arrow-keys/seiha-control-layer.json)

元に戻すときは、「Complex Modifications」の画面でルールの「Remove」を押す。

## 矢印：control + IJKL

`i`が上、`k`が下、`j`が左、`l`が右。Vimの`h` / `j` / `k` / `l`ではなくこの並びにしたのは、キーボードの矢印キーと同じ逆T字だから。覚えるというより、見たままで押せる。

```json
{
  "type": "basic",
  "from": {
    "key_code": "j",
    "modifiers": { "mandatory": ["control"], "optional": ["shift", "option", "command"] }
  },
  "to": [{ "key_code": "left_arrow" }]
}
```

`mandatory`に書いた`control`は、送るキーからは外れる。`optional`に書いた修飾キーは、押していればそのまま付いてくる。なので`shift`を足せば選択、`option`を足せば単語単位、`command`を足せば行頭・行末と、矢印キーと修飾キーの組み合わせがそのまま使える。

自分の設定では、`shift` + `option`のような組み合わせまで1つずつ書いて24個になっていた。配るJSONは`optional`でまとめて4個にしている。

ちなみに`control` + `a` / `e`（行頭 / 行末）はmacOSにもともとある操作なので、何も設定していない。controlレイヤーに矢印を足しても、Emacs由来のこのキーと並びが自然につながる。

## PageUp / PageDown：control + P / ;

`p`が上、`;`が下。矢印の延長で、`i` / `j` / `k` / `l`のすぐ右に置いた。上の段の`p`がPageUp、下の段の`;`がPageDownなので、矢印と同じく上の段が上、下の段が下になる。

## 英数 / かな：control + U / O

`u`で英数、`o`でかな。自分は「英数」「かな」と`command`の位置を入れ替えているので、「英数」「かな」はスペースから1つ外側にあって、親指を大きく横にずらす必要がある（[入れ替えの記事]({% post_url 2026-12-01-swap-eisuu-kana-and-command-on-mac %})）。`control` + `u` / `o`なら、ホームポジションに手を置いたまま入力を切り替えられる。

……という狙いだったけど、正直これはまだ慣れない。何年も「英数」「かな」キーを押してきた指が、つい元のキーに行ってしまう。

## 戻る / 進む：control + Q / W

ブラウザで戻る / 進むを一番よく使うので、左手だけで押せる`q` / `w`に置いた。

```json
{
  "type": "basic",
  "from": { "key_code": "q", "modifiers": { "mandatory": ["control"] } },
  "to": [{ "key_code": "close_bracket", "modifiers": ["command"] }]
}
```

中身は`command` + `[`（戻る）と`command` + `]`（進む）を送っているだけ。ただ、キーの名前に注意がいる。Karabinerのキー名はUS配列の位置で付いているので、JISキーボードの`[`キーは`close_bracket`、`]`キーは`backslash`になる。`open_bracket`と書くと、JISでは`@`キーを押したことになる。

US配列のキーボードで使う場合は、`close_bracket`を`open_bracket`に、`backslash`を`close_bracket`に書き換える。

## Esc：control + 左command

`control`を押したまま左`command`を押して離すと、Escになる。Escはあらゆる場面で押すので、これはめっちゃ使っている。キーボードの左上まで手を伸ばさなくていい。

```json
{
  "type": "basic",
  "from": { "key_code": "left_command", "modifiers": { "mandatory": ["control"] } },
  "to": [{ "key_code": "left_command", "modifiers": ["control"] }],
  "to_after_key_up": [{ "key_code": "escape" }]
}
```

押している間は普通に`control` + `command`として動き、離したときに`to_after_key_up`のEscが出る。

親指キーの設定編のルール（左`command`の単押しでEnter）と一緒に使う場合は、「Complex Modifications」の一覧で、このルールを親指キーのルールより上に置く。Karabinerは一覧の上のルールから順に当てはめるので、下にあると`control`を押していても単押しのEnterが先に効いてしまう。

## カタカナ変換：control + Y

`control` + `k`を下矢印にしたので、もともと`control` + `k`でできていた「入力中の文字をカタカナにする」が使えなくなった。これはよく使うので、`control` + `y`で`control` + `k`を送るようにして逃がしている。

```json
{
  "type": "basic",
  "from": { "key_code": "y", "modifiers": { "mandatory": ["control"] } },
  "to": [{ "key_code": "k", "modifiers": ["control"] }]
}
```

Karabinerの中で`control` + `y`から送った`control` + `k`は、もう一度矢印のルールにかかることはない。なので、ちゃんとカタカナ変換として届く。

## 使ってみて

英数 / かなに慣れないのを除けば、controlレイヤーで大きく困ったことはない。[考え方の記事]({% post_url 2026-11-22-keybindings-that-keep-hands-on-home-row %})の「代償」に書いたとおり、ターミナルの`control` + `l`（画面クリア）などは使えなくなる。それでも、矢印のために右手を動かさなくていいほうがずっと大きい。

## 次は

次の設定編では、右`command`を押しながら音量や明るさ、ウィンドウの配置を操作する右commandレイヤーの設定を書いている。

- [右commandを押しながら音量・ウィンドウ配置を操作するKarabiner設定]({% post_url 2026-12-01-karabiner-right-command-layer-volume-window %})
