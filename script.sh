#!/bin/bash
apt update
apt install -y apache2
INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)
INSTANCE_TYPE=$(curl -s http://169.254.169.254/latest/meta-data/instance-type)
AZ=$(curl -s http://169.254.169.254/latest/meta-data/placement/availability-zone)
apt install -y awscli
cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Server 1</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }

    body {
      min-height: 100vh;
      background: #0f0f0f;
      display: flex;
      align-items: center;
      justify-content: center;
      font-family: 'Segoe UI', sans-serif;
      color: #fff;
    }

    .container {
      text-align: center;
      padding: 60px 40px;
      background: #1a1a1a;
      border-radius: 20px;
      border: 1px solid #2a2a2a;
      box-shadow: 0 0 60px rgba(0, 200, 150, 0.1);
      max-width: 600px;
      width: 90%;
    }

    .badge {
      display: inline-block;
      background: #00c896;
      color: #000;
      font-size: 11px;
      font-weight: 700;
      letter-spacing: 2px;
      text-transform: uppercase;
      padding: 6px 16px;
      border-radius: 20px;
      margin-bottom: 24px;
    }

    h1 {
      font-size: 2.4rem;
      font-weight: 700;
      background: linear-gradient(90deg, #00c896, #00aaff);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      margin-bottom: 10px;
    }

    .subtitle {
      color: #888;
      font-size: 0.95rem;
      margin-bottom: 40px;
    }

    .info-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 16px;
      margin-bottom: 40px;
    }

    .info-card {
      background: #222;
      border: 1px solid #333;
      border-radius: 12px;
      padding: 16px;
      text-align: left;
    }

    .info-card .label {
      font-size: 10px;
      text-transform: uppercase;
      letter-spacing: 1.5px;
      color: #555;
      margin-bottom: 6px;
    }

    .info-card .value {
      font-size: 0.9rem;
      color: #00c896;
      font-weight: 600;
      word-break: break-all;
    }

    .footer {
      font-size: 0.8rem;
      color: #444;
    }

    .dot {
      display: inline-block;
      width: 8px;
      height: 8px;
      background: #00c896;
      border-radius: 50%;
      margin-right: 6px;
      animation: pulse 1.5s infinite;
    }

    @keyframes pulse {
      0%, 100% { opacity: 1; transform: scale(1); }
      50% { opacity: 0.4; transform: scale(0.8); }
    }
  </style>
</head>
<body>
  <div class="container">
    <div class="badge">&#x2022; Live</div>
    <h1>Server One</h1>
    <p class="subtitle">Terraform Deployed · AWS EC2</p>

    <div class="info-grid">
      <div class="info-card">
        <div class="label">Instance ID</div>
        <div class="value">$INSTANCE_ID</div>
      </div>
      <div class="info-card">
        <div class="label">Instance Type</div>
        <div class="value">$INSTANCE_TYPE</div>
      </div>
      <div class="info-card">
        <div class="label">Availability Zone</div>
        <div class="value">$AZ</div>
      </div>
      <div class="info-card">
        <div class="label">Web Server</div>
        <div class="value">Apache2</div>
      </div>
    </div>

    <p class="footer"><span class="dot"></span>Healthy and serving traffic</p>
  </div>
</body>
</html>
EOF
systemctl start apache2
systemctl enable apache2