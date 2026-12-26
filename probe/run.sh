#!/bin/bash
# extract the last-heredoc script, strip tabs like BuildKit, run it
go build -o /tmp/dfmt . || exit 1
for f in pr souhra; do
  echo "--- $1 $f"; /tmp/dfmt probe/$f.Dockerfile | tee /tmp/$f.out; /tmp/dfmt /tmp/$f.out | cmp - /tmp/$f.out && echo idempotent
  for v in probe/$f.Dockerfile /tmp/$f.out; do
    awk '/^RUN <<-EOF/{p=1;next} /^EOF$/{p=0} p' $v | sed 's/^\t*//' > /tmp/s.sh
    for sh in dash bash; do (cd $(mktemp -d); timeout 20 $sh /tmp/s.sh > o 2>&1; echo "$v $sh rc=$? $(md5sum < o)"; cat o); done
  done
done
