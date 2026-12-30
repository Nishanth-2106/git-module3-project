# Module 3: Git Version Control - Student Portal

## Run
1. Git install pannunga (git-scm.com).
2. Folder-la right click > Git Bash > `bash demo.sh`
3. Result `practice/work` folder-la irukum. History: `git log --oneline --graph --all`

## Topics covered
| Topic | Command |
|---|---|
| Init | git init |
| Clone | git clone |
| Add, Commit | git add, git commit |
| Push, Pull | git push, git pull |
| Ignore files | .gitignore |
| Branch | git switch -c |
| Merge | git merge |
| Rebase | git rebase |
| Conflict resolve | edit file, git add, git commit |
| SSH setup | below |

## SSH setup (GitHub, one time, unga system-la)
1. `ssh-keygen -t ed25519 -C "your@email.com"` (Enter press pannunga)
2. `cat ~/.ssh/id_ed25519.pub` - output-ah copy pannunga
3. GitHub > Settings > SSH and GPG keys > New SSH key > paste
4. `ssh -T git@github.com` - test
5. GitHub-la empty repo create panni, `practice/work` folder-la:
   `git remote set-url origin git@github.com:USERNAME/REPO.git`
   `git push -u origin main`

## Viva
- Merge: rendu history-yum join pannum (merge commit).
- Rebase: commits-ah pudhu base mela thirumba apply pannum (straight history).
- Conflict: same line-ah rendu branch-la maathina varum.
