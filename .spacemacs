;; -*- mode: emacs-lisp; lexical-binding: t -*-
;; このファイルは起動時に Spacemacs によって読み込まれます。
;;
;; ホームディレクトリに保存する必要があります。

(defun dotspacemacs/layers ()
  "レイヤー設定:この関数は、設定レイヤーの設定のみを変更します。"
  (setq-default
   ;; 使用するベースディストリビューション。これは `+distribution` ディレクトリに含まれるレイヤーです。
   ;; 現在利用可能なディストリビューションは `spacemacs-base` または `spacemacs` です。（デフォルトは 'spacemacs）
   dotspacemacs-distribution 'spacemacs

   ;; レイヤーの遅延インストール（つまり、サポートされているタイプのファイルが開かれたときにのみレイヤーがインストールされます）。
   ;; 設定可能な値は `all`、`unused`、および `nil` です。
   ;; `unused` は未使用のレイヤーのみを遅延インストールします（つまり、変数 `dotspacemacs-configuration-layers` に
   ;; リストされていないレイヤー）。`all` は、`dotspacemacs-configuration-layers` にリストされているレイヤーであっても、
   ;; 遅延インストールをサポートするすべてのレイヤーを遅延インストールします。
   ;; `nil` は遅延インストール機能を無効にします。その場合、インストールするには
   ;; 変数 `dotspacemacs-configuration-layers` に明示的にレイヤーを記述する必要があります。
   ;; （デフォルトは 'unused）
   dotspacemacs-enable-lazy-installation 'unused

   ;;
   ;; nil 以外の場合、Spacemacs はレイヤーを遅延インストールする前に確認を求めます。
   ;; (デフォルト t)
   dotspacemacs-ask-for-lazy-installation t

   ;; 設定レイヤーを探すための追加パスのリスト。
   ;;
   ;; パスの末尾にはスラッシュが必要です（例: "~/.mycontribs/"）
   dotspacemacs-configuration-layer-path '()

   ;;
   ;; ロードする設定レイヤーのリスト。
   dotspacemacs-configuration-layers
   '(
     ;; ----------------------------------------------------------------
     ;; すぐに使い始められる便利なレイヤーの例。
     ;; レイヤー名のコメントを解除し、`SPC f e R' (Vimスタイル) または
     ;; `M-m f e R' (Emacsスタイル) を押してインストールします。
     ;; ----------------------------------------------------------------
     ;; auto-completion
     ;; better-defaults
     emacs-lisp
     ;; git
     helm

     ;; lsp
     ;; markdown
     multiple-cursors
     ;; org
     ;; (shell :variables
     ;;        shell-default-height 30
     ;;        shell-default-position 'bottom)
     ;; spell-checking
     ;; syntax-checking
     ;; version-control
     treemacs)


   ;;
   ;; レイヤーにラップされずにインストールされる追加パッケージのリスト。
   ;; （一般的に、パッケージはインストールされるだけで、以下の user-config セクションで
   ;; load/require/use-package を使用してロードする必要があります）。
   ;; これらのパッケージに何らかの設定が必要な場合は、レイヤーの作成を検討してください。
   ;; 設定を `dotspacemacs/user-config' に記述することもできます。
   ;; パッケージのローカルバージョンを使用するには、`:location' プロパティを使用します:
   ;; '(your-package :location "~/path/to/your-package/")
   ;; また、依存関係は自動的に解決されないため、それらも含めてください。
   dotspacemacs-additional-packages '()

   ;; アップデートできないパッケージのリスト。
   dotspacemacs-frozen-packages '()

   ;;
   ;; インストールおよびロードされないパッケージのリスト。
   dotspacemacs-excluded-packages '()

   ;;
   ;; パッケージをインストールする際の Spacemacs の挙動を定義します。
   ;; 設定可能な値は `used-only'、`used-but-keep-unused'、および `all' です。
   ;;
   ;; `used-only' は、明示的に使用されているパッケージのみをインストールし、未使用のパッケージと
   ;; 未使用の依存関係を削除します。
   ;; `used-but-keep-unused' は、使用されているパッケージのみをインストールしますが、
   ;; 未使用のものは削除しません。`all' は、Spacemacs がサポートする *すべての* パッケージを
   ;; インストールし、それらをアンインストールすることはありません。
   ;;
   ;; (デフォルトは `used-only')
   dotspacemacs-install-packages 'used-only))

(defun dotspacemacs/init ()
  "Initialization:
This function is called at the very beginning of Spacemacs startup,
before layer configuration.
It should only modify the values of Spacemacs settings."
  ;; この setq-default sexp は、サポートされているすべての Spacemacs 設定の網羅的なリストです。
  (setq-default
   ;; ELPA リポジトリにアクセスするための最大許容時間（秒）。
   ;; (デフォルト 5)
   dotspacemacs-elpa-timeout 5

   ;; 起動完了時に `gc-cons-threshold' と `gc-cons-percentage' を設定します。
   ;; これは高度なオプションであり、ガベージコレクション操作によるパフォーマンスの問題が
   ;; 疑われる場合を除き、変更しないでください。
   ;; (デフォルト '(100000000 0.1))
   dotspacemacs-gc-cons '(100000000 0.1)

   ;; 起動完了時に `read-process-output-max' を設定します。
   ;; これは外部プロセスから読み取られるデータの量を定義します。
   ;; これを 1 MB 以上に設定すると、Emacs 27 で LSP サーバーのパフォーマンスが向上するはずです。
   ;;
   ;; (デフォルト (* 1024 1024))
   dotspacemacs-read-process-output-max (* 1024 1024)

   ;;
   ;; nil 以外の場合、Spacelpa リポジトリがロックされたバージョンのパッケージを
   ;; インストールするための主要なソースになります。
   ;; nil の場合、Spacemacs は MELPA から最新バージョンのパッケージをインストールします。
   ;; Spacelpa は現在実験的な状態ですので、テスト目的でのみ使用してください。
   ;;
   ;; (デフォルト nil)
   dotspacemacs-use-spacelpa nil

   ;; nil 以外の場合、ダウンロードされた Spacelpa アーカイブの署名を検証します。
   ;;
   ;; (デフォルト t)
   dotspacemacs-verify-spacelpa-archives t

   ;; nil 以外の場合、現在のブランチが `develop' ではないときに、
   ;; Spacemacs は起動時にアップデートを確認します。
   ;; アップデートの確認は git コマンドを介して行われるため、Emacs を起動するたびに
   ;; GitHub サービスを呼び出すことに注意してください。
   ;; (デフォルト nil)
   dotspacemacs-check-for-update nil

   ;; nil 以外の場合、パッケージディレクトリを評価するフォーム。
   ;; 例えば、Emacs のバージョンごとに異なるパッケージディレクトリを使用するには、
   ;; これを `emacs-version' に設定します。 (デフォルト 'emacs-version)
   dotspacemacs-elpa-subdirectory 'emacs-version

   ;; `vim'、`emacs' または `hybrid' のいずれか。
   ;;
   ;; `hybrid' は `vim' と同様ですが、 `insert state' が Emacs のキーバインドを持つ
   ;; `hybrid state' に置き換えられます。値は `:variables' キーワードを含むリストにすることも
   ;; できます（レイヤーと同様）。利用可能な変数の詳細については、ドキュメントの
   ;; 編集スタイル（editing styles）セクションを確認してください。
   ;; (デフォルト 'vim)
   dotspacemacs-editing-style 'emacs

   ;;
   ;; nil 以外の場合、Spacemacs バッファにバージョン文字列を表示します。
   ;; (spacemacs version)@(emacs version) として表示されます。
   ;; (デフォルト t)
   dotspacemacs-startup-buffer-show-version t

   ;;
   ;; 起動時のバナーを指定します。デフォルト値は `official' で、
   ;; 公式の Spacemacs ロゴを表示します。
   ;; 整数値はテキストバナーのインデックス、`random' は `core/banners'
   ;; ディレクトリ内のランダムなテキストバナーを選択します。
   ;; 文字列値は、お使いの Emacs ビルドでサポートされている画像形式へのパスである必要があります。
   ;;
   ;; 値が nil の場合、バナーは表示されません。 (デフォルト 'official)
   dotspacemacs-startup-banner 'official

   ;;
   ;; スケールファクターは、起動バッファのバナーのスケーリング（サイズ）を制御します。
   ;; デフォルト値は `auto' で、すべてのバッファの内容が収まるようにロゴを自動的にスケーリングします。
   ;; 最大で画像本来の高さ、最小で 3 行分の高さになります。
   ;; 数値（整数または浮動小数点）に設定すると、デフォルトのロゴサイズに対する
   ;; 固定のスケーリング係数として使用されます。
   dotspacemacs-startup-banner-scale 'auto

   ;;
   ;; 起動バッファに表示する項目のリスト、または `(list-type . list-size)`
   ;; 形式の連想リスト。nil の場合は無効になります。
   ;; list-type に指定できる値は以下の通りです。
   ;;
   ;; `recents' `recents-by-project' `bookmarks' `projects' `agenda' `todos'。
   ;; リストのサイズが nil の場合、`spacemacs-buffer-startup-lists-length' が
   ;; 適用されます。
   ;; 特殊なケースとして `recents-by-project' があります。この場合、list-type は
   ;; `(recents-by-project . (7 . 5))' のような数値のペアである必要があり、
   ;; 最初の数値はプロジェクトの制限数、2番目の数値はプロジェクト内の最近使ったファイルの
   ;; 制限数です。
   dotspacemacs-startup-lists '((recents . 5)
                                (projects . 7))

   ;;
   ;; ホームバッファがリサイズイベントに応答する必要がある場合は真。 (デフォルト t)
   dotspacemacs-startup-buffer-responsive t

   ;;
   ;; 起動リストの各行の前に番号を表示します。 (デフォルト t)
   dotspacemacs-show-startup-list-numbers t

   ;;
   ;; 数値キーの入力間の最小遅延（秒）。 (デフォルト 0.4)
   dotspacemacs-startup-buffer-multi-digit-delay 0.4

   ;;
   ;; nil 以外の場合、Spacemacs ホームバッファのエントリや見出しにファイルアイコンを表示します。
   ;;
   ;; これはターミナルや、 "nerd-icons" パッケージまたはフォントがインストールされていない場合は
   ;; 効果がありません。
   ;; (デフォルト nil)
   dotspacemacs-startup-buffer-show-icons nil

   ;; 新しい空バッファのデフォルトのメジャーモード。
   ;; 指定できる値は `text-mode' のようなモード名、または Fundamental モードを
   ;; 使用する場合は `nil' です。
   ;;
   ;; (デフォルト `text-mode')
   dotspacemacs-new-empty-buffer-major-mode 'text-mode

   ;; scratch バッファのデフォルトのメジャーモード (デフォルト `text-mode')
   dotspacemacs-scratch-mode 'text-mode

   ;;
   ;; nil 以外の場合、*scratch* バッファが永続化されます。
   ;; *scratch* バッファに書いた内容は自動的に保存され、復元されます。
   dotspacemacs-scratch-buffer-persistent nil

   ;;
   ;; nil 以外の場合、*scratch* バッファで `kill-buffer' を実行すると、
   ;; 削除する代わりにバッファを隠します（bury）。
   dotspacemacs-scratch-buffer-unkillable nil

   ;;
   ;; scratch バッファの初期メッセージ（例: "Welcome to Spacemacs!"）
   ;;
   ;; (デフォルト nil)
   dotspacemacs-initial-scratch-message nil

   ;; テーマのリスト。リストの最初のテーマが Spacemacs 起動時にロードされます。
   ;; `SPC T n' を押すと、リスト内の次のテーマに切り替わります（ダークとライトの
   ;; 2つのバリアントを使用する場合に便利です）。
   ;; 外部パッケージのテーマは `:package' で定義でき、また `:location' で
   ;; テーマパッケージをダウンロードするように定義することもできます。
   ;; 詳細なテーマ仕様については DOCUMENTATION.org の themes セクションを参照してください。
   dotspacemacs-themes '(spacemacs-dark
                         spacemacs-light)

   ;;
   ;; Spaceline のテーマを設定します。サポートされているテーマは `spacemacs'、
   ;; `all-the-icons'、`custom'、`doom'、`vim-powerline' および `vanilla' です。
   ;; 最初の3つは spaceline テーマです。`doom' は doom-emacs のモードラインです。
   ;; `vanilla' はデフォルトの Emacs モードラインです。
   ;; `custom' はユーザー定義のテーマです。独自の spaceline テーマを作成する方法については
   ;; DOCUMENTATION.org を参照してください。
   ;; 値はシンボル、または追加のプロパティを含むリストを指定できます。
   ;;
   ;; (デフォルト '(spacemacs :separator wave :separator-scale 1.5))
   dotspacemacs-mode-line-theme '(spacemacs :separator wave :separator-scale 1.5)

   ;;
   ;; nil 以外の場合、GUI 版 Emacs でカーソルの色がステート（状態）の色と一致します。
   ;;
   ;; (デフォルト t)
   dotspacemacs-colorize-cursor-according-to-state t

   ;; デフォルトフォント、または優先順位付きのフォントリスト。
   ;; この設定はターミナルで Emacs を実行している場合は効果がありません。
   ;; ここで設定されたフォントは default および fixed-pitch フェイスに使用されます。
   ;; `:size' は非負の整数（ピクセルサイズ）または浮動小数点（ポイントサイズ）で
   ;; 指定できます。
   ;; ポイントサイズはデバイスに依存しないため、推奨されます。 (デフォルト 10.0)
   dotspacemacs-default-font '("Source Han Code JP"
                               :size 13.0
                               :weight normal

                               :width normal
                               :powerline-scale 1.1)

   ;;
   ;; デフォルトのアイコンフォント。 `all-the-icons' または `nerd-icons' を指定できます。
   dotspacemacs-default-icons-font 'all-the-icons

   ;;
   ;; リーダーキー (デフォルト "SPC")
   dotspacemacs-leader-key "SPC"

   ;;
   ;; Emacs コマンド `M-x' に使用されるキー（リーダーキーを押した後に使用）。
   ;;
   ;; (デフォルト "SPC")
   dotspacemacs-emacs-command-key "SPC"

   ;; Vim の Ex コマンドに使用されるキー (デフォルト ":")
   dotspacemacs-ex-command-key ":"

   ;;
   ;; `emacs state' および `insert state' でアクセス可能なリーダーキー
   ;;
   ;; (デフォルト "M-m")
   dotspacemacs-emacs-leader-key "M-m"

   ;; メジャーモードリーダーキーは、`<leader> m` を押すのと同等のショートカットキーです。
   ;; 無効にするには `nil` に設定してください。 (デフォルト ",")
   dotspacemacs-major-mode-leader-key ","

   ;;
   ;; `emacs state' および `insert state' でアクセス可能なメジャーモードリーダーキー。
   ;;
   ;; (デフォルトはターミナルモードでは "C-M-m"、GUI モードでは "M-<return>")
   ;;
   ;; したがって、M-RET は GUI とターミナルの両方のモードでリーダーキーとして機能するはずです。
   ;; C-M-m もターミナルモードでは機能するはずですが、GUI モードでは機能しません。
   dotspacemacs-major-mode-emacs-leader-key (if window-system "M-<return>" "C-M-m")

   ;;
   ;; これらの変数は、GUI において `C-i' と `TAB'、および `C-m' と `RET' という
   ;; キーペアに別々のコマンドを割り当てるかどうかを制御します。
   ;; nil 以外の値に設定すると、 `C-i' と TAB、または `C-m' と `RET' に個別のコマンドを
   ;; 割り当てることができます。ターミナルでは、通常これらのペアは区別できないため、
   ;; これは GUI でのみ機能します。 (デフォルト nil)
   dotspacemacs-distinguish-gui-tab nil

   ;;
   ;; デフォルトレイアウトの名前 (デフォルト "Default")
   dotspacemacs-default-layout-name "Default"

   ;;
   ;; nil 以外の場合、デフォルトのレイアウト名がモードラインに表示されます。
   ;;
   ;; (デフォルト nil)
   dotspacemacs-display-default-layout nil

   ;; nil 以外の場合、起動時に最後に自動保存されたレイアウトが自動的に復元されます。
   ;;
   ;; (デフォルト nil)
   dotspacemacs-auto-resume-layouts nil

   ;; nil 以外の場合、新しいレイアウトを作成するときにレイアウト名を自動生成します。
   ;; 「番号によるレイアウトへのジャンプ」コマンドを使用する場合にのみ効果があります。
   ;; (デフォルト nil)
   dotspacemacs-auto-generate-layout-names nil

   ;; このサイズ（MB）を超える大きなファイルを開く際、パフォーマンスの問題を避けるために
   ;; literal（リテラル）モードで開くかどうかを確認するプロンプトを表示します。
   ;; ファイルをリテラルで開くということは、メジャーモードやマイナーモードが
   ;; アクティブにならないことを意味します。 (デフォルトは 1)
   dotspacemacs-large-file-size 1

   ;;
   ;; ファイルを自動保存する場所。指定可能な値は、元のファイルと同じ場所に
   ;; 自動保存する `original'、キャッシュディレクトリ内の別のファイルに
   ;; 自動保存する `cache'、および自動保存を無効にする `nil' です。
   ;;
   ;; (デフォルト 'cache)
   dotspacemacs-auto-save-file-location 'cache

   ;; キャッシュに保持するロールバック・スロットの最大数。
   ;; (デフォルト 5)
   dotspacemacs-max-rollback-slots 5

   ;; nil 以外の場合、ペースト用の一時状態（transient-state）が有効になります。
   ;; 有効にすると、何かを貼り付けた後に `C-j' や `C-k' を数回押すことで、
   ;; `kill-ring' 内の要素を切り替えることができます。 (デフォルト nil)
   dotspacemacs-enable-paste-transient-state nil

   ;; which-key の遅延時間（秒）。
   ;; which-key バッファは、現在のキーストローク・シーケンスにバインドされた
   ;; コマンドを一覧表示するポップアップです。
   ;; (デフォルト 0.4)
   dotspacemacs-which-key-delay 0.4

   ;; which-key フレームの表示位置。
   ;; 指定可能な値は `right'、`bottom'、および `right-then-bottom' です。
   ;; right-then-bottom は、まずフレームを右側に表示しようと試みます。
   ;; 十分なスペースがない場合は下側に表示します。
   ;;
   ;; また、以下の形式のドット対を使用して posframe を使用することも可能です：
   ;; `(posframe . position)'。ここで position は `center'、`top-center'、
   ;; `bottom-center'、`top-left-corner'、`top-right-corner'、
   ;; `bottom-left-corner'、`bottom-right-corner' のいずれかです。
   ;; (デフォルト 'bottom)
   dotspacemacs-which-key-position 'bottom

   ;;
   ;; `switch-to-buffer' がバッファをどこに表示するかを制御します。nil の場合、
   ;; `switch-to-buffer' は、別の同じ目的のウィンドウが利用可能であっても、
   ;; 現在のウィンドウにバッファを表示します。
   ;; nil 以外の場合、`switch-to-buffer' はバッファを現在のウィンドウに
   ;; 表示できる場合でも、同じ目的のウィンドウに表示します。 (デフォルト nil)
   dotspacemacs-switch-to-buffer-prefers-purpose nil

   ;;
   ;; `spacemacs/alternate-buffer' (SPC TAB) などのコマンドの後に
   ;; tab キーを連続して押すことで、前のバッファ/ウィンドウなどを巡回できるようにします。
   ;; 詳細については、このオプションのドキュメント文字列を参照してください。
   ;;
   ;; 現在および将来のすべてのサイクリング・コマンドでサイクリングを有効にするには、
   ;; オプションを t に設定します。
   ;; あるいは、現在サポートされているコマンドのサブセットを選択することもできます：
   ;; '(alternate-buffer alternate-window)。
   ;; (デフォルト nil)
   dotspacemacs-enable-cycling nil

   ;; `spacemacs/toggle-maximize-window' (SPC w m) を実行した際に、
   ;; サイドウィンドウ（treemacs や neotree によって作成されたものなど）を
   ;; 保持するか最小化するかを決定します。 (デフォルト t)
   dotspacemacs-maximize-window-keep-side-windows t

   ;;
   ;; nil の場合、load-hints は無効です。t の場合、 `load-hints' を有効にします。
   ;; これにより、最も可能性の高いパスを `load-path' の先頭に配置し、
   ;; `load-path' 全体を探索する手間を減らします。
   ;; これは Windows 上で Spacemacs を高速化するための実験的な機能です。
   ;; 詳細は FAQ.org の "load-hints" セクションを参照してください。
   dotspacemacs-enable-load-hints nil

   ;; t の場合、フルパッケージロードを避けるために `package-quickstart' 機能を
   ;; 有効にします。それ以外の場合は `package-quickstart' を試行しません (デフォルト nil)。
   ;; 詳細は FAQ.org の "package-quickstart" セクションを参照してください。
   dotspacemacs-enable-package-quickstart nil

   ;;
   ;; nil 以外の場合、Spacemacs のロード中にプログレスバーが表示されます。
   ;; これにより、一部のシステムや Emacs ビルドでは起動時間が長くなる可能性があるため、
   ;; ロード時間を短縮したい場合は nil に設定してください。 (デフォルト t)
   dotspacemacs-loading-progress-bar t

   ;;
   ;; nil 以外の場合、Emacs 起動時にフレームがフルスクリーンになります。 (デフォルト nil)
   ;; (Emacs 24.4 以上のみ)
   dotspacemacs-fullscreen-at-startup nil

   ;; nil 以外の場合、`spacemacs/toggle-fullscreen' はネイティブのフルスクリーンを
   ;; 使用しません。OSX でフルスクリーンのアニメーションを無効にするために使用します。
   ;; (デフォルト nil)
   dotspacemacs-fullscreen-use-non-native nil

   ;;
   ;; nil 以外の場合、Emacs 起動時にフレームが最大化されます。
   ;; `dotspacemacs-fullscreen-at-startup' が nil の場合にのみ効果があります。
   ;;
   ;; (デフォルト t) (Emacs 24.4 以上のみ)
   dotspacemacs-maximized-at-startup nil

   ;;
   ;; nil 以外の場合、Emacs 起動時にフレームの装飾（タイトルバーなど）がなくなります。
   ;; この変数と `dotspacemacs-maximized-at-startup' を組み合わせることで、
   ;; 外側のボックスなしでフルスクリーンを実現できます。また、内部の境界線も無効にします。
   ;; (デフォルト nil)
   dotspacemacs-undecorated-at-startup nil

   ;; フレームがアクティブまたは選択されているときの透明度レベルを
   ;; 記述する (0..100) の範囲の値（数値が大きいほど不透明）。
   ;; 透明度は `toggle-transparency' で切り替えることができます。
   ;; (デフォルト 90)
   dotspacemacs-active-transparency 90

   ;; フレームが非アクティブまたは未選択のときの透明度レベルを
   ;; 記述する (0..100) の範囲の値（数値が大きいほど不透明）。
   ;; 透明度は `toggle-transparency' で切り替えることができます。
   ;; (デフォルト 90)
   dotspacemacs-inactive-transparency 90

   ;; フレームの背景がアクティブまたは選択されているときの透明度レベルを
   ;; 記述する (0..100) の範囲の値（数値が大きいほど不透明）。
   ;; 透明度は `toggle-background-transparency' で切り替えることができます。
   ;; (デフォルト 90)
   dotspacemacs-background-transparency 90

   ;; nil 以外の場合、一時状態（transient-state）のタイトルを表示します。
   ;; (デフォルト t)
   dotspacemacs-show-transient-state-title t

   ;; nil 以外の場合、一時状態のキーのカラーガイドヒントを表示します。
   ;; (デフォルト t)
   dotspacemacs-show-transient-state-color-guide t

   ;; nil 以外の場合、モードラインにユニコード記号が表示されます。
   ;;
   ;; Emacs をデーモンとして使用し、GUI でのみユニコード文字を表示したい場合は、
   ;; 値をクォートされた `display-graphic-p' に設定してください。 (デフォルト t)
   dotspacemacs-mode-line-unicode-symbols t

   ;;
   ;; nil 以外の場合、スムーズスクロール（ネイティブスクロール）が有効になります。
   ;; スムーズスクロールは、ポイントが画面の上端または下端に達したときに
   ;; 表示位置を中央に戻す Emacs のデフォルトの挙動をオーバーライドします。
   ;; (デフォルト t)
   dotspacemacs-smooth-scrolling t

   ;;
   ;; スクロール中にスクロールバーを表示します。自動非表示の時間は
   ;; この変数に数値を設定することで構成できます。 (デフォルト t)
   dotspacemacs-scroll-bar-while-scrolling t

   ;; 行番号のアクティブ化を制御します。
   ;; `t'、`relative' または `visual' に設定すると、すべての `prog-mode'
   ;; および `text-mode' の派生モードで行番号が有効になります。
   ;; `relative' に設定すると、相対的な行番号になります。
   ;; `visual' に設定すると、これも相対的ですが、表示上の行のみがカウントされます。
   ;; 例えば、折りたたまれた行はカウントされず、折り返された行は複数行として
   ;; カウントされます。
   ;;
   ;; この変数は、より細かく制御するためにプロパティリストに設定することもできます：
   ;;
   ;; '(:relative nil
   ;;   :visual nil
   ;;   :disabled-for-modes dired-mode
   ;;                       doc-view-mode
   ;;                       markdown-mode
   ;;                       org-mode
   ;;
   ;;                       pdf-view-mode
   ;;                       text-mode
   ;;   :size-limit-kb 1000)
   ;;
   ;; plist で使用する場合、 `visual' は `relative' よりも優先されます。
   ;; (デフォルト nil)
   dotspacemacs-line-numbers 'relative

   ;;
   ;; コードの折りたたみ方法。指定可能な値は `evil'、`origami'、`vimish' です。
   ;; (デフォルト 'evil)
   dotspacemacs-folding-method 'evil

   ;;
   ;; nil 以外であり、かつ `dotspacemacs-activate-smartparens-mode' も nil 以外の場合、
   ;; プログラミングモードで `smartparens-strict-mode' が有効になります。
   ;;
   ;; (デフォルト nil)
   dotspacemacs-smartparens-strict-mode nil

   ;; nil 以外の場合、プログラミングモードで smartparens-mode が有効になります。
   ;;
   ;; (デフォルト t)
   dotspacemacs-activate-smartparens-mode t

   ;; nil 以外の場合、インサートモードで閉じ括弧 `)' キーを押すと、
   ;; 自動的に追加された閉じ括弧、ブラケット、引用符などを通り越します。
   ;;
   ;; これは `)' を押す前に `C-q' を押すことで一時的に無効にできます。 (デフォルト nil)
   dotspacemacs-smart-closing-parenthesis nil

   ;;
   ;; デリミタ（区切り文字）を強調表示するスコープを選択します。
   ;; 指定可能な値は `any'、`current'、`all'、または `nil' です。
   ;; デフォルトは `all'（任意のスコープを強調表示し、現在のスコープを強調する）です。
   ;;
   ;; (デフォルト 'all)
   dotspacemacs-highlight-delimiters 'all

   ;; nil 以外の場合、Emacs サーバーがまだ実行されていなければ起動します。
   ;; (デフォルト nil)
   dotspacemacs-enable-server nil

   ;; Emacs サーバーのソケットの場所を設定します。
   ;;
   ;; nil の場合、Emacs のデフォルトを使用します。それ以外の場合は、
   ;; \"~/.emacs.d/server\" のようなディレクトリパスを指定します。
   ;; `dotspacemacs-enable-server' が nil の場合は効果がありません。
   ;;
   ;; (デフォルト nil)
   dotspacemacs-server-socket-dir nil

   ;; nil 以外の場合、終了時にサーバーを開いたままにするように終了関数をアドバイスします。
   ;; (デフォルト nil)
   dotspacemacs-persistent-server nil

   ;; 検索ツールの実行可能ファイル名のリスト。
   ;; Spacemacs はリストの中で最初にインストールされているツールを使用します。
   ;; サポートされているツールは `rg'、`ag'、`ack'、および `grep' です。
   ;; (デフォルト '("rg" "ag" "ack" "grep"))
   dotspacemacs-search-tools '("rg" "ag" "ack" "grep")

   ;;
   ;; 元に戻す/やり直し（undo/redo）機能に使用されるバックエンド。
   ;; 指定可能な値は `undo-redo'、`undo-fu'、および `undo-tree' です。
   ;; `evil-undo-system' も参照してください。
   ;;
   ;; undo-tree との間で undo システムを変更しても、保存された undo 履歴は
   ;; 引き継がれないことに注意してください。 (デフォルト `undo-redo')
   dotspacemacs-undo-system 'undo-redo

   ;;
   ;; フレームタイトルの設定用のフォーマット指定。
   ;; %a - `abbreviated-file-name'、または `buffer-name'
   ;;
   ;; %t - `projectile-project-name'
   ;; %I - `invocation-name'
   ;; %S - `system-name'
   ;;
   ;; %U - $USER の内容
   ;; %b - バッファ名
   ;;
   ;; %f - 訪問したファイル名
   ;; %F - フレーム名
   ;;
   ;; %s - プロセスのステータス
   ;; %p - ウィンドウの上端より上にあるバッファの割合、または Top, Bot, All
   ;;
   ;; %P - ウィンドウの下端より上にあるバッファの割合、場合によっては Top, Bot, All
   ;;
   ;; %m - モード名
   ;; %n - 適切であれば Narrow
   ;;
   ;; %z - バッファ、ターミナル、キーボードのコーディングシステムの記憶術
   ;;
   ;; %Z - %z と同様だが、行末形式を含む
   ;;
   ;; nil の場合、Spacemacs は `spacemacs/title-prepare' によって常にフレームタイトルを
   ;; 計算するのではなく、パフォーマンスの問題を避けるためにデフォルトの
   ;; `frame-title-format' を使用します。
   ;;
   ;; (デフォルト "%I@%S")
   dotspacemacs-frame-title-format "%I@%S"

   ;; アイコンタイトルのフォーマット指定
   ;;
   ;; (デフォルト nil - frame-title-format と同じ)
   dotspacemacs-icon-title-format nil

   ;;
   ;; すべての prog-mode および text-mode 派生モード（c++-mode、python-mode、
   ;; emacs-lisp、html-mode、rst-mode など）で末尾の空白をカラー強調表示します。
   ;;
   ;; (デフォルト t)
   dotspacemacs-show-trailing-whitespace t

   ;; バッファ保存時に空白を削除します。
   ;; 指定可能な値は、空行や長い空白のシーケンスを積極的に削除する `all'、
   ;; 行末の空白のみを削除する `trailing'、変更された行の空白のみを削除する
   ;; `changed'、またはクリーンアップを無効にする `nil' です。
   ;; 変数 `global-spacemacs-whitespace-cleanup-modes' は、
   ;; どのメジャーモードで空白のクリーンアップをデフォルトで有効または無効にするかを
   ;; 制御します。
   ;;
   ;; (デフォルト nil)
   dotspacemacs-whitespace-cleanup nil

   ;; nil 以外の場合、シンプルなモードの仮想インデントを修正しようとする
   ;; `clean-aindent-mode' をアクティブにします。これは `go-mode' などで
   ;; 報告されているように、モード固有のインデント処理と干渉する可能性があります。
   ;; その場合はここで無効にしてください。
   ;;
   ;; (デフォルト t)
   dotspacemacs-use-clean-aindent-mode t

   ;; nil 以外の場合、プロンプトで y の代わりに SPC を受け入れます。
   ;; (デフォルト nil)
   dotspacemacs-use-SPC-as-y nil

   ;; nil 以外の場合、入力されたキーボードレイアウトに合わせて数字行をシフトします
   ;; (insert state のみ)。現在サポートされているキーボードレイアウトは：
   ;; `qwerty-us', `qwertz-de' および `querty-ca-fr' です。
   ;;
   ;; 新しいレイアウトは `spacemacs-editing' レイヤーに追加できます。
   ;; (デフォルト nil)
   dotspacemacs-swap-number-row nil

   ;;
   ;; nil または秒数。 nil 以外の場合、指定された秒数アイドル状態になった後に
   ;; zone-out（スクリーンセーバーのような動作）します。
   ;; (デフォルト nil)
   dotspacemacs-zone-out-when-idle nil

   ;; Spacemacs の README.org ファイルを表示する際に
   ;; `spacemacs/prettify-org-buffer' を実行します。
   ;; (デフォルト nil)
   dotspacemacs-pretty-docs nil

   ;;
   ;; nil の場合、ホームバッファはアジェンダ項目と TODO のフルパスを表示します。
   ;; nil 以外の場合、ファイル名のみが表示されます。
   dotspacemacs-home-shorten-agenda-source nil

   ;;
   ;; nil 以外の場合、一部の Spacemacs ファイルをバイトコンパイルします。
   dotspacemacs-byte-compile nil))

(defun dotspacemacs/user-env ()
  "環境変数の設定。
この関数は、Emacsセッションの環境変数を定義します。デフォルトでは、`spacemacs/load-spacemacs-env' を呼び出し、`~/.spacemacs.env' または `~/.spacemacs.d/.spacemacs.env' で宣言された環境変数を読み込みます。
詳細については、このファイルのヘッダーを参照してください。"
  (spacemacs/load-spacemacs-env)
  )

(defun dotspacemacs/user-init ()
  "ユーザーコードの初期化：
この関数は、`dotspacemacs/init' の直後、レイヤー設定の前に呼び出されます。
主に、パッケージの読み込み前に設定する必要のある変数に使用されます。
不明な場合は、まず `dotspacemacs/user-config' で設定してみてください。"
  )

(defun dotspacemacs/user-config ()
  "ユーザーコードの設定：
この関数は、Spacemacsの起動処理の最後に、レイヤー設定の後に呼び出されます。
パッケージの読み込み前に設定する必要のある変数を除き、ここに設定コードを記述してください。"
  )


;;
;; このコメント以降には何も記述しないでください。ここは Emacs が
;; カスタム変数の定義を自動生成する場所です。
