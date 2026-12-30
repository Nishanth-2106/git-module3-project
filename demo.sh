#!/usr/bin/env bash
# Module 3 demo: run in Git Bash ->  bash demo.sh
set -e
rm -rf practice && mkdir practice && cd practice

git init --bare -q remote.git                     # local "GitHub"
git -C remote.git symbolic-ref HEAD refs/heads/main

git init -q work && cd work                       # INIT
git symbolic-ref HEAD refs/heads/main
git config user.name "Nishanth S"
git config user.email "student@example.com"
git config core.autocrlf false

printf '*.log\n.env\nbin/\nobj/\n' > .gitignore    # .GITIGNORE
echo "secret=123" > .env                          # ignored file
printf '<h1>Student Portal</h1>\n<p>Welcome</p>\n' > index.html
git add .                                         # ADD
git commit -qm "Initial commit"                   # COMMIT
git remote add origin ../remote.git
git push -qu origin main                          # PUSH

cd .. && git clone -q remote.git friend           # CLONE
cd friend
git config user.name "Friend"
git config user.email "friend@example.com"
git config core.autocrlf false
echo "Contact: college office" > contact.txt
git add . && git commit -qm "Add contact" && git push -q
cd ../work && git pull -q                         # PULL

git switch -qc feature/about                      # BRANCH
echo "About our college" > about.txt
git add . && git commit -qm "Add about page"
git switch -q main
git merge -q --no-ff feature/about -m "Merge feature/about"   # MERGE

git switch -qc feature/marks                      # REBASE
echo "Maths: 90" > marks.txt
git add . && git commit -qm "Add marks"
git switch -q main
echo "Version 1.0" > version.txt
git add . && git commit -qm "Add version"
git switch -q feature/marks
git rebase -q main
git switch -q main && git merge -q feature/marks

git switch -qc feature/title                      # CONFLICT
sed -i 's/Welcome/Welcome Students/' index.html
git commit -qam "Change greeting (branch)"
git switch -q main
sed -i 's/Welcome/Welcome All/' index.html
git commit -qam "Change greeting (main)"
git merge feature/title || echo ">> Conflict vandhuduchu, ippo resolve panrom"
printf '<h1>Student Portal</h1>\n<p>Welcome All Students</p>\n' > index.html
git add index.html && git commit -qm "Resolve merge conflict"
git push -q

git log --oneline --graph --all
echo "DONE"
