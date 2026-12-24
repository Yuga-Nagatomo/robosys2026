#!/bin/bash
# SPDX-FileCopyrightText: 2026 Yuga Nagatomo
# SPDX-License-Identifier: BSD-3-Clause

ng () {
    echo "${1}行目のテスト失敗"
    res=1
}

res=0

### SINGLE INPUT ###
out=$(echo "ラーメン" | ./calorie 2>/dev/null)
expected="醤油ラーメン,470
味噌ラーメン,550
豚骨ラーメン,600
塩ラーメン,450"

[ "${out}" = "${expected}" ] || ng "$LINENO"

### MULTIPLE INPUT ###
out=$(printf 'ラーメン\nカレー\n牛丼\n' | ./calorie 2>/dev/null)
expected="醤油ラーメン,470
味噌ラーメン,550
豚骨ラーメン,600
塩ラーメン,450
カレーライス,750
牛丼,700"

[ "${out}" = "${expected}" ] || ng "$LINENO"

### BLANK LINE ###
out=$(printf 'ラーメン\n\n牛丼\n' | ./calorie 2>/dev/null)
expected="醤油ラーメン,470
味噌ラーメン,550
豚骨ラーメン,600
塩ラーメン,450
牛丼,700"

[ "${out}" = "${expected}" ] || ng "$LINENO"

### UNKNOWN INPUT ###
out=$(echo "寿司" | ./calorie 2>/dev/null)
status=$?

[ "${status}" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

err=$(echo "寿司" | ./calorie 2>&1 >/dev/null)
[ "${err}" = "該当する料理が見つかりません: 寿司" ] || ng "$LINENO"

### MIXED INPUT ###
out=$(printf 'ラーメン\n寿司\n牛丼\n' | ./calorie 2>/dev/null)
status=$?

[ "${status}" = 1 ] || ng "$LINENO"
expected="醤油ラーメン,470
味噌ラーメン,550
豚骨ラーメン,600
塩ラーメン,450
牛丼,700"

[ "${out}" = "${expected}" ] || ng "$LINENO"

### EMPTY INPUT ###
out=$(printf '' | ./calorie 2>/dev/null)
status=$?

[ "${status}" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

err=$(printf '' | ./calorie 2>&1 >/dev/null)
[ "${err}" = "料理名を入力してください。" ] || ng "$LINENO"

[ "${res}" = 0 ] && echo OK
exit $res
