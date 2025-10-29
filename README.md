sudo chmod +x /usr/local/bin/test_monitor.sh
sudo systemctl daemon-reload
sudo systemctl enable test_monitor.timer
sudo systemctl start test_monitor.timer
