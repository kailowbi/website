---
title: "Caps Lockを左クリックにして、トラックボールでのドラッグを楽にするKarabiner設定【seiha式キーバインド】"
description: "Karabiner-Elements で Caps Lock を左クリックにする。押している間はボタンを押したままになるので、左手で Caps Lock を押さえて右手でトラックボールを転がせばドラッグできる。ワンクリックで読み込める JSON 付き。"
tags: [keyboard]
emoji: "🖱️"
---

トラックボールの[Nape Pro](https://www.gizmodo.jp/article/amazon-keychron-napepro/)を使っている。キーボードのスペースキーの手前に置いて、ホームポジションのまま親指でカーソルを動かせるトラックボールで、[「seiha式キーバインド」]({% post_url 2026-11-22-keybindings-that-keep-hands-on-home-row %})の「ホームポジションから手を離さない」とも相性がいい。

ただ、ドラッグがやりにくかった。ボタンを押したまま、同じ手でボールを転がす必要がある。片手でボタンを押さえながら、ボールを思った方向に転がすのは難しい。

なので、Caps Lockを左クリックにした。左手でCaps Lockを押さえて、右手でボールを転がす。クリックとカーソル移動を左右の手に分けたら、ドラッグが普通にできるようになった。

## とりあえず試したい人向け

Karabiner-Elementsが入っていれば、下のリンクから読み込める。

**[Karabiner-Elementsに読み込む](karabiner://karabiner/assets/complex_modifications/import?url={{ "/assets/files/karabiner-caps-lock-to-click-for-trackball/seiha-caps-lock-click.json" | absolute_url | url_encode }})**

1. リンクを押すとKarabiner-Elementsが開き、読み込むか聞かれるので「Import」を押す
2. 「Complex Modifications」の画面で、ルールの「Enable」を押す

リンクが開かない場合は、JSONをダウンロードして`~/.config/karabiner/assets/complex_modifications/`に置けば、同じ画面の「Add predefined rule」から選べる。

[seiha-caps-lock-click.json をダウンロード](/assets/files/karabiner-caps-lock-to-click-for-trackball/seiha-caps-lock-click.json)

元に戻すときは、「Complex Modifications」の画面でルールの「Remove」を押す。

## 設定の中身

```json
{
  "type": "basic",
  "from": {
    "key_code": "caps_lock",
    "modifiers": { "optional": ["shift", "option", "command"] }
  },
  "to": [{ "pointing_button": "button1" }]
}
```

`to`にキーではなく`pointing_button`を書くと、マウスのボタンを送れる。`button1`が左クリック、`button2`が右クリック。

ポイントは、Caps Lockを押している間ずっと、左ボタンも押したままの扱いになること。押してすぐ離せば普通のクリック、押したままカーソルを動かせばドラッグ、離したところでドロップになる。ドラッグのために特別な設定をしているわけではなく、キーを押す・離すがそのままボタンを押す・離すになっているだけ。

なので、こんな使い方ができる。

- 文字の範囲選択：Caps Lockを押したまま、ボールを転がして選ぶ
- ファイルやウィンドウの移動：Caps Lockを押したまま運んで、目的の場所で離す
- 長押しのメニュー：Caps Lockを押しっぱなしにする

### 修飾キーと組み合わせる

`optional`に`shift` / `option` / `command`を入れているので、これらを押しながらCaps Lockを押すと、`shift` + クリックのような普通の修飾キー付きクリックになる。`command` + クリックでリンクを新しいタブで開く、`shift` + クリックで範囲を広げる、などもそのまま使える。

`control`だけ入れていないのは、自分は`control` + Caps Lockを別の用途（右手をテンキーにするレイヤー）に使っているから。これは別の記事で書く。

## 使ってみて

トラックボールを使っているときは、ドラッグのたびにこれを使っている。逆に、MacBookのトラックパッドで操作しているときはあまり使わない。トラックパッドなら、押し込んだまま指を滑らせればドラッグできる。

なので、トラックボールや、ボタンを押しながら動かしにくいポインティングデバイスを使っている人向けの設定だと思う。

ちなみに、Caps Lockとしては使えなくなる。大文字を続けて打ちたいときは、`shift`を押しながら打つことになる。

自分の設定では、仮想マシン（Parallels）の中だけはCaps Lockを`control`にしている。配るJSONには、この条件は入れていない。
