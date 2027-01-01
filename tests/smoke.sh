#!/usr/bin/env bash
#
# ビルドしたイメージでデータベースに書き込み、読み出した内容を確かめる。
# .github/workflows/docker-image.yml から実行する。
#
# 使い方:
#   bash tests/smoke.sh <イメージ名>

set -euo pipefail

IMAGE="${1:?イメージ名を指定してください}"

# 実行できる README の使用例が無いため、書き込みと読み出しで代える。
# ファイル名を渡すのは、実行ユーザーが /data に書き込めることも確かめるため。
sql="create table t(a integer, b text); insert into t values (1,'x'),(2,'y'); select a, b from t order by a;"
expected=$'1|x\n2|y'
actual="$(echo "$sql" | docker run -i --rm --network none "$IMAGE" smoke.db)"
if [ "$actual" != "$expected" ]; then
  printf '出力が期待値と違います\n--- 期待値\n%s\n--- 実際\n%s\n' "$expected" "$actual" >&2
  exit 1
fi
echo "ok - 書き込みと読み出し"
