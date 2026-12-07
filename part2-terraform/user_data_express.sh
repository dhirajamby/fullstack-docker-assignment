#!/bin/bash
set -eux

apt-get update
apt-get install -y git curl

curl -fsSL https://deb.nodesource.com/setup_22.x | bash -
apt-get install -y nodejs

git clone "${repo_url}" /opt/fullstack-docker-assignment

cd /opt/fullstack-docker-assignment/frontend

npm install --omit=dev

cat > /etc/systemd/system/express.service <<'SERVICE'
[Unit]
Description=Express Frontend
After=network.target

[Service]
WorkingDirectory=/opt/fullstack-docker-assignment/frontend
Environment="PORT=3000"
Environment="BACKEND_URL=http://${flask_private_ip}:5000"
ExecStart=/usr/bin/node /opt/fullstack-docker-assignment/frontend/server.js
Restart=always

[Install]
WantedBy=multi-user.target
SERVICE

systemctl daemon-reload
systemctl enable express
systemctl start express
