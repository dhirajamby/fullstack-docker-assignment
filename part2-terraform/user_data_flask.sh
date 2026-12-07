#!/bin/bash
set -eux

apt-get update
apt-get install -y git python3 python3-venv python3-pip

git clone "${repo_url}" /opt/fullstack-docker-assignment

cd /opt/fullstack-docker-assignment/backend

python3 -m venv venv
./venv/bin/pip install -r requirements.txt
./venv/bin/pip install gunicorn

cat > /etc/systemd/system/flask.service <<'SERVICE'
[Unit]
Description=Flask Backend
After=network.target

[Service]
WorkingDirectory=/opt/fullstack-docker-assignment/backend
ExecStart=/opt/fullstack-docker-assignment/backend/venv/bin/gunicorn --workers 2 --bind 0.0.0.0:5000 app:app
Restart=always

[Install]
WantedBy=multi-user.target
SERVICE

systemctl daemon-reload
systemctl enable flask
systemctl start flask
