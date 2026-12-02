---
title: "右commandを押しながら音量・ウィンドウ配置を操作するKarabiner設定【seiha式キーバインド 設定編3】"
description: "右 command + I / K で音量、S / F でウィンドウを左右半分に配置、J / L / O で YouTube を操作する Karabiner-Elements の設定。ウィンドウ配置で hyper キーを挟んでいる理由と、ワンクリックで読み込める JSON を載せている。"
tags: [keyboard]
emoji: "🔊"
---

右`command`を押しているあいだは、音量や明るさ、ウィンドウの配置のような、Mac全体に効く操作になる。音量を変えるのにキーボードの一番上の段まで指を伸ばしたり、ウィンドウを半分にするのにマウスで端までドラッグしたりしなくていい。

[「seiha式キーバインド」の考え方]({% post_url 2026-11-22-keybindings-that-keep-hands-on-home-row %})で書いた配置のうち、この記事では右commandレイヤーの設定を書く。[親指キー]({% post_url 2026-11-23-karabiner-command-tap-to-enter-backspace %})、[controlレイヤー]({% post_url 2026-12-01-karabiner-control-layer-arrow-keys %})に続く3本目。

| キー | 動き |
|---|---|
| 右`command` + `i` / `k` | 音量を上げる / 下げる |
| 右`command` + `e` / `d` | 画面を明るく / 暗く |
| 右`command` + `s` / `f` | ウィンドウを左半分 / 右半分に |
| 右`command` + `w` / `x` / `v` | ウィンドウを左上 / 左下 / 右下に |
| 右`command` + `r` | ウィンドウを元のサイズに戻す |
| 右`command` + `j` / `l` / `o` | YouTubeの巻き戻し / 早送り / 再生・一時停止 |
| 右`command` + `1`〜`4` | デスクトップ1〜4に切り替え |

## 右commandを使う理由

macOS標準のショートカット（コピーや保存）は、全部左`command`で押すと決めている。そうすると右`command`はまるごと空くので、ここをMac全体の操作の置き場にした。

ちなみに右`command`の単押しは、[親指キーの設定編]({% post_url 2026-11-23-karabiner-command-tap-to-enter-backspace %})でBackspaceにしている。押しながら他のキーを押せばこのレイヤー、すぐ離せばBackspace、という使い分けになる。

## とりあえず試したい人向け

Karabiner-Elementsが入っていれば、下のリンクから読み込める。音量・明るさ・再生 / 一時停止・ウィンドウ配置の4つのルールに分けてある。

**[Karabiner-Elementsに読み込む](karabiner://karabiner/assets/complex_modifications/import?url={{ "/assets/files/karabiner-right-command-layer-volume-window/seiha-right-command-layer.json" | absolute_url | url_encode }})**

1. リンクを押すとKarabiner-Elementsが開き、読み込むか聞かれるので「Import」を押す
2. 「Complex Modifications」の画面で、使いたいルールの「Enable」を押す

リンクが開かない場合は、JSONをダウンロードして`~/.config/karabiner/assets/complex_modifications/`に置けば、同じ画面の「Add predefined rule」から選べる。

[seiha-right-command-layer.json をダウンロード](/assets/files/karabiner-right-command-layer-volume-window/seiha-right-command-layer.json)

ウィンドウ配置のルールは、これだけでは動かない。下の「ウィンドウ配置」の節にあるmacOS側の設定も必要。

## 音量と明るさ：位置で覚える

```json
{
  "type": "basic",
  "from": { "key_code": "i", "modifiers": { "mandatory": ["right_command"] } },
  "to": [{ "key_code": "volume_increment" }]
}
```

音量は`i`で上げて`k`で下げる。controlレイヤーで矢印の上下に使っているのと同じキーなので、「上の段が上げる」で覚えられる。明るさは左手側の上下で、`e`が明るく、`d`が暗く。

キーボードの一番上の段にも音量キーはあるけど、押すたびに手がホームポジションから離れる。右`command`なら、打っている手の形のまま音量を変えられる。

## ウィンドウ配置：hyperキーを挟む

ウィンドウを左右半分や四隅に寄せるのは、macOS 15（Sequoia）から入った標準の機能を使っている。メニューの「ウインドウ」>「移動とサイズ変更」にある項目で、標準のショートカットは`fn` + `control` + 矢印。

ただ、これはターミナルを開いているとターミナルに取られて効かない。最初は`command` + `control` + 矢印に割り当て直したけど、今度はVS Codeでターミナルにフォーカスしているときと、ターミナルアプリのcmuxで効かなかった。

そこで、`command` + `control` + `option` + `shift`の4つを同時に押す組み合わせ（hyperキーと呼ばれる）に割り当てた。こんな押し方をするショートカットはまずないので、どのアプリともぶつからない。もちろん人間の指で4つ同時に押すのは無理なので、Karabinerで右`command` + `s`をhyper + `←`に変えて送っている。

```json
{
  "type": "basic",
  "from": { "key_code": "s", "modifiers": { "mandatory": ["right_command"] } },
  "to": [{ "key_code": "left_arrow", "modifiers": ["command", "control", "option", "shift"] }]
}
```

右`command` + `s`をmacOS側に直接設定できればhyperを挟まなくて済むけど、macOSのショートカット設定は左右の`command`を区別しない。右`command` + `s`を設定したつもりでも、`command` + `s`（保存）とぶつかる。

### macOS側の設定

メニュー項目へのショートカットは、ターミナルで`defaults write`すれば登録できる。自分は次のスクリプトを実行している。

[set-window-shortcuts.sh をダウンロード](/assets/files/karabiner-right-command-layer-volume-window/set-window-shortcuts.sh)

```sh
defaults write -g NSUserKeyEquivalents -dict-add '左' -string '@^~$←'
defaults write -g NSUserKeyEquivalents -dict-add 'Left' -string '@^~$←'
defaults write -g NSUserKeyEquivalents -dict-add '右' -string '@^~$→'
defaults write -g NSUserKeyEquivalents -dict-add 'Right' -string '@^~$→'
# 左上 / 左下 / 右下 / 前のサイズに戻す も同じ形で登録する
```

`@`が`command`、`^`が`control`、`~`が`option`、`$`が`shift`。メニューの項目名で一致させる仕組みなので、英語メニューのアプリでも効くように英語の項目名にも同じキーを登録している。登録したあと、開いているアプリを再起動すると反映される。

システム設定の「キーボード」>「キーボードショートカット」>「アプリのショートカット」から、項目名を入力して登録しても同じことになる。

## YouTube：Tweaks for YouTubeと組み合わせる

動画の操作は、ほぼYouTubeを見るときに使っている。止める、少し戻す、先に送る、をマウスで再生バーまで行かずに、右`command` + `j` / `l` / `o`でできるようにした。

- `o`（再生 / 一時停止）は、Macのメディアキーと同じものを送っている。YouTubeに限らず、今再生しているものが止まる
- `j` / `l`（巻き戻し / 早送り）は、Chrome拡張の[Tweaks for YouTube](https://chromewebstore.google.com/detail/tweaks-for-youtube/ogkoifddpkoabehfemkolflcjhklmkge)で`option` + `shift` + `9` / `0`をシークに割り当てておき、Karabinerからそのキーを送っている

`j` / `l`はこの拡張の設定が前提になるので、配るJSONには入れていない。

## デスクトップの切り替え

右`command` + `1`〜`4`は、hyper + `1`〜`4`を送っている。macOSの「デスクトップ1へ切り替える」などのショートカットをhyper + 数字にしておくと、右`command` + 数字でデスクトップを切り替えられる。これもmacOS側の設定が要るので、配るJSONには入れていない。

## 使ってみて困ったところ

たまに、左`command`と同じ感覚で右`command`でショートカットを押してしまう。キーボードの右寄りにあるキーを使うショートカットは、右`command`で押したほうが指が楽なので、つい手が出る。でも右`command`はこのレイヤーなので、思っていたのと違う操作になる。頻度は低いので、そのまま使っている。

## 次は

右`command`と左`command`を同時に押してアプリを開く「起動レイヤー」は、別の記事で書く。
