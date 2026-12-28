#import "@preview/touying:0.7.3": *
#import "@preview/cjk-unbreak:0.2.3": remove-cjk-break-space
#import "@preview/codly:1.3.0": *
#import "@preview/cetz:0.5.2"
#import "@preview/cetz-plot:0.1.4": plot
#import "setoka.typ": *

#show: codly-init.with()

#show: remove-cjk-break-space

#show: setoka-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: [
      コードゴルフ入門 \
      Anybatross ハンズオン
    ],
    subtitle: [YAPC::Tokyo 2026],
    author: [nsfisis (いまむら)],
    date: datetime(year: 2026, month: 11, day: 28),
  ),
  config-common(preamble: {
    codly(
      fill: rgb("#eee"),
      lang-format: none,
      number-format: none,
      zebra-fill: none,
    )
  })
)

#set text(font: "BIZ UDPGothic", lang: "ja")
#show raw: set text(font: "UDEV Gothic 35")

#let color-subtle = luma(60)
#let color-accent = rgb("#ffa500")

#let score(n) = {
  text(fill: color-accent, weight: "bold")[#n];[ byte]
}

#let golf-step(n, body) = {
  set align(center + horizon)

  block(
    width: 100%,
    height: 100%,
    fill: rgb("#eee"),
    radius: 0.3em,
    inset: (x: 0.8em, y: 0.6em),
    {
      set align(left + top)
      place(top + right, box(
        fill: white,
        stroke: 2pt + color-accent,
        radius: 0.3em,
        inset: (x: 0.5em, y: 0.3em),
        text(size: 24pt, fill: black)[
          #text(weight: "bold")[#n] #text(size: 0.7em)[byte]
        ],
      ))
      set text(size: 30pt)
      no-codly(body)
    },
  )
}

#title-slide()

#about-slide()

---

#[
  #set align(horizon)
  #set text(size: 26pt)

  #speaker-note[
    お前誰やねんという話なんですが、去年の YAPC::Fukuoka 2025 の、今回と同じコードゴルフコンテストで 1 位になっています。ディフェンディングチャンピオンということになりますね。

    一昨年の YAPC::Hiroshima でも似たような催しが開かれたんですが、こちらでは 2 位でした。

    また、コードゴルフの運営側として、YAPC とは別のカンファレンスで、PHPer コードバトルや Swift コードバトルといった、同じくコードゴルフの企画をやっていました。
  ]

  == プレイヤー

  - YAPC::Hiroshima 2024 Perlbatross: 2位
  - YAPC::Fukuoka 2025 Anybatross: 1位

  == 運営

  - PHPerKaigi 2024-2026: PHPer コードバトル
  - iOSDC Japan 2024-2025: Swift コードバトル
]

---

#[
  #set align(center + horizon)

  #speaker-note[
    というわけで、今日はコードゴルフについてやっていくわけですが、そもそもコードゴルフとはなんぞや、と。
  ]

  #utils.fit-to-width[
    コードゴルフとは？
  ]
]

---

#[
  #set align(center + horizon)

  #speaker-note[
    コードゴルフとは、与えられた問題を解くプログラムを、できるだけ短く書くというものです。
  ]

  #utils.fit-to-width[
    与えられた問題を解く \
    プログラムを \
    *できるだけ短く*書く
  ]
]

---

#[
  #set align(center + horizon)

  #speaker-note[
    具体的な問題で見てみましょう。
  ]

  #utils.fit-to-width[やってみよう]
]

---

#[
  #set align(center + horizon)
  #set text(size: 48pt)

  #speaker-note[
    標準入力の各行に整数が 1 つずつ与えられるので、その合計した値を出力してください、という問題が与えられたとします。
  ]

  == 問題

  標準入力の各行に整数が\
  1 つずつ与えられる。 \
  合計した値を出力せよ
]

---

#[
  #speaker-note[
    普通に Perl で書くなら、こんな感じですかね。私は Perl をコードゴルフでしか使わないので、これが普通かどうかよくわからないんですけど。

    118 バイトです。標準入力から各行の数字を受け取って、合計値を出力しています。

    これを同じ動作のまま、なるべく短く書こう、この 118 という数字をなるべく減らしていこう、というのがコードゴルフです。

    明らかに無駄な箇所が何個か見つかりますよね。

    まず、use strict と use warnings。これは要りません。コードゴルフでは同じ挙動をすればいいので、strict じゃない方が嬉しいわけです。
  ]

  #golf-step(118)[
    ```perl
    use strict;
    use warnings;

    my $sum = 0;
    while (my $line = <STDIN>) {
        chomp $line;
        $sum += $line;
    }
    print $sum;
    ```
  ]
]

---

#[
  #speaker-note[
    次に、変数名は明らかに無駄ですね。`$sum` とか `$line` とか、可読性なんて知ったこっちゃないということで、1 文字にしましょう。
  ]

  #golf-step(91)[
    ```perl
    my $sum = 0;
    while (my $line = <STDIN>) {
        chomp $line;
        $sum += $line;
    }
    print $sum;
    ```
  ]
]

---

#[
  #speaker-note[
    my はローカル変数の宣言ですが、これも要りません。グローバルで何が悪い、という話ですね。
  ]

  #golf-step(76)[
    ```perl
    my $s = 0;
    while (my $l = <STDIN>) {
        chomp $l;
        $s += $l;
    }
    print $s;
    ```
  ]
]

---

#[
  #speaker-note[
    次に、標準入力から受け取った行の改行を削るために chomp を呼んでいますが、Perl だと数字の後ろについている余計なものは無視されるので、chomp を呼ぶ必要はありません。行ごと削れます。
  ]

  #golf-step(70)[
    ```perl
    $s = 0;
    while ($l = <STDIN>) {
        chomp $l;
        $s += $l;
    }
    print $s;
    ```
  ]
]

---

#[
  #speaker-note[
    変数に足し算をした場合、初期値は勝手に 0 ということになるので、初期化も要りません。
  ]

  #golf-step(56)[
    ```perl
    $s = 0;
    while ($l = <STDIN>) {
        $s += $l;
    }
    print $s;
    ```
  ]
]

---

#[
  #speaker-note[
    さて、ここからだいぶコードゴルフめいてきます。先に変換後のコードをお見せします。
  ]

  #golf-step(48)[
    ```perl
    while ($l = <STDIN>) {
        $s += $l;
    }
    print $s;
    ```
  ]
]

---

#[
  #speaker-note[
    while の中に入れていた変数 `$l` が消えました。

    `<>` は Perl だとダイヤモンド演算子と呼ばれたりするんですが、これを while の条件に書くと、標準入力から 1 行受け取って、`$_` という特殊変数に代入するところまでを一気にやってくれます。

    というわけで、変数 `$l` や STDIN を全部消し去ることができます。

    次も、先に変換後をお見せしましょう。
  ]

  #golf-step(38)[
    ```perl
    while (<>) {
        $s += $_;
    }
    print $s;
    ```
  ]
]

---

#[
  #speaker-note[
    Perl で後置 while と呼ばれる文法を使っています。繰り返す中身を先に書いて、while の後ろに条件を書くことで、条件を満たしている間ループする処理を 1 行で書けます。これで括弧などの余計なものが削れます。

    次に、この while を for に置き換えます。while と for はもちろん機能としては違うんですが、今回の場合はほぼ同じ動作をするので、短い for に置き換えます。
  ]

  #golf-step(28)[
    ```perl
    $s += $_ while <>;
    print $s;
    ```
  ]
]

---

#[
  #speaker-note[
    さらに、変数 `$s` を削っていきましょう。
  ]

  #golf-step(26)[
    ```perl
    $s += $_ for <>;
    print $s;
    ```
  ]
]

---

#[
  #speaker-note[
    `$\` は、先ほどの `$_` と同じく特殊変数と呼ばれるもので、print するときに末尾に自動的に付加される文字列です。

    本来は改行やヌルバイト、タブなどの区切り文字を入れて、レコードの区切りに使うものなんですが、今回は「print を呼んだら勝手に出力される便利な入れ物」として使います。

    ここに数字の合計を入れてしまって、print には出力するものを指定せず print とだけ書く。そうすると `$\` が勝手に出力されるので、それを出力結果にしようというわけです。

    最後に、空白や改行を詰めてぎゅっとすると……
  ]

  #golf-step(23)[
    ```perl
    $\ += $_ for <>;
    print;
    ```
  ]
]

---

#[
  #speaker-note[
    こんな感じですかね。19 バイト。

    ……と、まだ終わりじゃないんです。もう 1 バイト削れます。

    一番最後のセミコロン、これは要りません。Perl は最後のセミコロンがなくても動きます。
  ]

  #golf-step(19)[
    ```perl
    $\+=$_ for<>;print;
    ```
  ]
]

---

#[
  #speaker-note[
    これでよし。

    最初は 100 何バイトとかあったのが、18 バイトまで減らすことができました。これがコードゴルフです。
  ]

  #golf-step(18)[
    ```perl
    $\+=$_ for<>;print
    ```
  ]
]

---

#[
  #set align(center + horizon)

  #speaker-note[
    最後に、コードゴルフの魅力についてお話しできればと思います。
  ]

  #utils.fit-to-width[コードゴルフの魅力]
]

---

#[
  #set align(center + horizon)

  #speaker-note[
    まずは、なんといってもパズルとして楽しい、解いていて楽しいというところがあると思います。

    普通のパズルや謎解きと違って、コードゴルフは作問者が正解を知っているとは限らないんですね。作問したときは 100 バイトぐらいが最短かなと思っていたら、85 とかまで行っていた、みたいなことは結構よくあります。

    そういう意味でも、どんどん縮まっていく過程が楽しい、というのは大きな魅力の 1 つだと思います。
  ]

  #utils.fit-to-width[パズルとして楽しい]
]

---

#[
  #set align(center + horizon)

  #speaker-note[
    次に、対象の言語について詳しくなる、というのが挙げられます。

    今の Perl のコードゴルフにしたって、特殊変数や変な文法を色々知っていないとできません。コードゴルフを真剣にやろうとすると、大体その言語のマニュアルや標準ライブラリの一覧をずっと眺めることになるので、その言語に詳しくなります。

    だからといって業務に役立つかと言われると、残念ながら詳しくならなくていいところがどんどん詳しくなっていくので、ちょっと微妙なところなんですが……。少なくとも、その言語に詳しくなる、いつも使っている言語が好きになる、というのは大きな効果として言えるんじゃないかと思います。
  ]

  #utils.fit-to-width[言語に詳しくなる]
]

---

#[
  #set align(center + horizon)

  #speaker-note[
    というわけで皆さん、YAPC::Tokyo 2026 Anybatross コードゴルフコンテスト、やっていきましょう！
  ]

  #utils.fit-to-width[Let\'s golf!]
]
