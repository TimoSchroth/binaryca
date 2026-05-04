cd /opt/binaryca/scripts/paperclip-reset

chmod +x *.sh

./01-create-db.sh
./02-stop-company.sh
./03-reset-volume.sh
./04-start-company.sh

# starting onboardin:
docker exec -it binaryca-company sh -lc "cd /app && pnpm paperclipai onboard"

./05-allow-hosts.sh
./06-fix-permissions.sh
./07-restore-skills.sh
./08-health-check.sh
