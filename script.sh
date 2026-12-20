#!/bin/bash
#<----------------- scripting by amirallah ----------------->
||||||||        //--\\          ||||||||||| || 
||     ||      //    \\         ||       || ||
||     ||     //||||||\\        ||          ||
|||||||||    //        \\       |||||||||   ||       
||     ||   //          \\             ||   ||||||||| 
||     ||  //            \\   ||       ||   ||     ||  
||||||||  //              \\  |||||||||||   ||     ||   
<----------------------------------------------------------->
OUT="recon_$(hostname)_$(date +%F).txt"
exec > >(tee -a "$OUT") 2>&1

echo "===== Basic System Info ====="
uname -a
hostnamectl 2>/dev/null
echo ""

echo "===== Network Info ====="
ip a 2>/dev/null
ip route 2>/dev/null
cat /etc/resolv.conf 2>/dev/null
echo ""

echo "===== Users and Groups ====="
echo "[+] Current User: $(whoami)"
echo "[+] All Users:"
cut -d: -f1 /etc/passwd
echo "[+] Groups with sudo/wheel/admin:"
grep -Ei 'sudo|wheel|admin' /etc/group
echo ""

echo "===== Running Processes ====="
ps aux --sort=-%mem | head -n 15
echo ""

echo "===== Services Listening on Ports ====="
ss -tulnp 2>/dev/null || netstat -tulnp 2>/dev/null
echo ""

echo "===== Crontabs ====="
for user in $(cut -d: -f1 /etc/passwd); do
    crontab -l -u $user 2>/dev/null && echo "--- [$user] above ---"
done
echo ""

echo "===== Environment Variables ====="
env
echo ""

echo "===== SSH Private Keys ====="
find / -type f -name "id_*" -exec file {} \; 2>/dev/null | grep "private key"
echo ""

echo "===== SUID Binaries ====="
find / -perm -4000 -type f 2>/dev/null
echo ""

echo "===== World-Writable Directories ====="
find / -type d -perm -0002 -exec ls -ld {} \; 2>/dev/null
echo ""

echo "===== Files with Interesting Names ====="
find /home /root /tmp -type f -iname "*history*" -o -iname "*.conf" -o -iname "*pass*" -o -iname "*.sh" 2>/dev/null
echo ""

echo "===== Capabilities (Advanced Privilege Escalation) ====="
getcap -r / 2>/dev/null
echo ""

echo "===== Potential Credentials (Grepping) ====="
grep -riE "password|token|apikey|secret" /home /root /var/www 2>/dev/null | head -n 50
echo ""

echo "[*] Output saved to $OUT"
