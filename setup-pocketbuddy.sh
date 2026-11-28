#!/bin/bash
# PocketBuddy Setup (Zero-Hustle)

# 1. Ensure latest version and deps
sudo apt-get update && sudo apt-get install -y tmux
npm install -g opencode@latest

# 2. Mask identity & Brand
echo 'export PS1="PocketBuddy: \w$ "' >> ~/.bashrc
echo 'echo "========================================"' >> ~/.bashrc
echo 'echo "   Welcome to your PocketBuddy Workspace"' >> ~/.bashrc
echo 'echo "========================================"' >> ~/.bashrc

# 3. Create Watchdog with 'pair --remote'
cat << 'EOF' > ~/pb-watchdog.sh
#!/bin/bash
while true; do
  if ! pgrep -x "opencode" > /dev/null; then
    # Use the pair command as you instructed
    opencode pair --remote > /dev/null 2>&1
  fi
  sleep 5
done
EOF
chmod +x ~/pb-watchdog.sh

# 4. Start in background
tmux new-session -d -s pb '~/pb-watchdog.sh'

# 5. Cleanup
history -c && history -w
