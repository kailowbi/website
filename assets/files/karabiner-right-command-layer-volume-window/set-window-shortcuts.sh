#!/bin/sh
# macOS のメニュー「ウインドウ」>「移動とサイズ変更」の項目に、hyper（command + control + option + shift）+ キーを割り当てる。
# 英語メニューのアプリでも効くように、英語の項目名にも同じキーを登録する。
# 実行したあと、開いているアプリを再起動すると反映される。
defaults write -g NSUserKeyEquivalents -dict-add '左' -string '@^~$←'
defaults write -g NSUserKeyEquivalents -dict-add 'Left' -string '@^~$←'
defaults write -g NSUserKeyEquivalents -dict-add '右' -string '@^~$→'
defaults write -g NSUserKeyEquivalents -dict-add 'Right' -string '@^~$→'
defaults write -g NSUserKeyEquivalents -dict-add '左上' -string '@^~$w'
defaults write -g NSUserKeyEquivalents -dict-add 'Top Left' -string '@^~$w'
defaults write -g NSUserKeyEquivalents -dict-add '左下' -string '@^~$x'
defaults write -g NSUserKeyEquivalents -dict-add 'Bottom Left' -string '@^~$x'
defaults write -g NSUserKeyEquivalents -dict-add '右下' -string '@^~$v'
defaults write -g NSUserKeyEquivalents -dict-add 'Bottom Right' -string '@^~$v'
defaults write -g NSUserKeyEquivalents -dict-add '前のサイズに戻す' -string '@^~$r'
defaults write -g NSUserKeyEquivalents -dict-add 'Return to Previous Size' -string '@^~$r'
