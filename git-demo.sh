#!/usr/bin/env bash
set -e
mkdir GitDemo
cd GitDemo
git init -b main
echo 'Welcome to Shopping App' > app.txt
git add app.txt
git commit -m 'Initial commit'
for n in 1 2 3 4 5; do
  git checkout main
  git checkout -b developer$n
  echo "Developer $n feature" > feature$n.txt
  git add feature$n.txt
  git commit -m "Developer $n feature"
done
git checkout main
for n in 1 2 3 4 5; do git merge --no-ff developer$n -m "Merge developer$n"; done
git checkout -b conflict1
echo 'Developer 1 changes' > app.txt
git commit -am 'Developer 1 update'
git checkout main
git checkout -b conflict2
echo 'Developer 2 changes' > app.txt
git commit -am 'Developer 2 update'
git checkout main
git merge conflict1
if ! git merge conflict2; then
  echo 'Developer 1 and Developer 2 changes' > app.txt
  git add app.txt
  git commit -m 'Resolved merge conflict'
fi
git log --oneline --graph --all
