#!/bin/bash
set -e
 
apt update -y
 
apt install -y nodejs npm git nginx
 
cd /opt
 
if [ ! -d "organic-ghee" ]; then
    git clone https://github.com/Suwetha07/organic-ghee.git
fi
 
cd /opt/organic-ghee
 
npm install
 
npm install dotenv
 
fuser -k 5656/tcp || true
 
nohup env PORT=5656 MONGODB_URI=your_mongodb_atlas_uri_here SESSION_SECRET=organicghee_secret_key node src/app.js > /opt/organic-ghee/app.log 2>&1 &
 
sleep 5
 
cat > /etc/nginx/sites-available/organic-ghee << NGINXEOF
server {
    listen 80;
    server_name _;
    location / {
        proxy_pass http://127.0.0.1:5656;
        proxy_http_version 1.1;
        proxy_set_header Host \$host;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection upgrade;
        proxy_cache_bypass \$http_upgrade;
        proxy_connect_timeout 60s;
        proxy_send_timeout 60s;
        proxy_read_timeout 60s;
    }
    location /static/ {
        proxy_pass http://127.0.0.1:5656/static/;
    }
}
NGINXEOF
 
ln -sf /etc/nginx/sites-available/organic-ghee /etc/nginx/sites-enabled/organic-ghee
rm -f /etc/nginx/sites-enabled/default
nginx -t
systemctl restart nginx
systemctl enable nginx