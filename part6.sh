cd ~/Documents/fortebreach

# (save each part as part1.sh … part5.sh, then:)
bash part1.sh
bash part2.sh
bash part3.sh
bash part4.sh
bash part5.sh

chmod +x scripts/*.sh
make check           # should say: structure OK

# clean up the scripts
rm part1.sh part2.sh part3.sh part4.sh part5.sh
rm -f bootstrap.sh

# commit
git add .
git commit -m "chore: initialize fortebreach — authorized pentest skills workflow"

# push
gh repo create fortebreach --private \
  --description "Authorized pentest skills workflow — scope-gated, 6-gate validation, OWASP WSTG + MITRE ATT&CK + ARTEX analysis" \
  --source=. --remote=origin --push

gh repo view --web