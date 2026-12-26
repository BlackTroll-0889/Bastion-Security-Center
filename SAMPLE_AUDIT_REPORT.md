# 📋 Наочний приклад звіту (Bastion 360° & Posture Audit)

Нижче наведено знеособлений зразок телеметричного звіту **Bastion Security Center** (без імен користувачів, серійних номерів та локальних IP), який формується після натискання кнопки **«1-Клік Аудит»** або запуску `bastion-audit`.

```text
=========================================================================
   BASTION LINUX SECURITY FRAMEWORK — POSTURE & DRIFT AUDIT v6.7
=========================================================================
Знімок станом на : 2026-12-26 12:00:00 EET | Uptime: 1 hour, 15 minutes
Хост / Ядро      : bastion-host / Linux-zen (Hardened) | Профіль: Desktop

1. ЯДРО, RESTRICTED MODULES ТА ЦІЛІСНІСТЬ ПАКЕТІВ
  [OK]       Lockdown: integrity (активний режим захисту ядра)
  [OK]       Sysctl hardening: 2/1/1/1/0 (kptr/dmesg/bpf/syncookies/suid)
  [OK]       Kernel Hardening+: kexec_load_disabled=1 | restricted kernel modules: 31
  [OK]       Yama ptrace_scope=1 | Мікрокод CPU: актуальний
  [OK]       Package Integrity: критичних підмін бінарних файлів не виявлено
  [OK]       Package CVE Updates: 0 пакетів до оновлення (Arch Security Tracker)

2. SANDBOX VERIFICATION, ПРОЦЕСИ ТА КОНТРОЛЬ ДОСТУПУ
  [OK]       AppArmor: 156 профілів enforce | обмежено системних процесів: 2
  [OK]       Sandbox Verification: відкритих неізольованих десктоп-програм не виявлено
  [OK]       Контроль доступу: Faillock (6 спроб -> блок 10 хв) | Sudo timeout=0
  [OK]       Secret & Privilege Hygiene: права ключів суворі (600) | SUID у нормі

3. NETWORK EXPOSURE, ФАЄРВОЛИ ТА DNS
  [OK]       UFW (nftables): активний, incoming=deny, outgoing=deny (IPv6=disabled)
  [OK]       Kernel Kill Switch: IPv4 OUTPUT=DROP | маршрут виходу виключно через wg0
  [OK]       VPN Tunnel (WireGuard): активний (wg0=UP, конфіг 600, handshake OK)
  [OK]       OpenSnitch: active, DefaultAction=deny (UI підключено)
  [OK]       DNS-over-TLS: увімкнено | витоків UDP/TCP 53 не виявлено
  [OK]       Приватність мережі: hBlock (1,448,901 доменів) | MAC-рандомізація=yes

4. АУДИТ, FIM, АНТИВІРУС ТА БЕКАПИ
  [OK]       Auditd: enabled=2, втрат подій=0, правил=20
  [OK]       AIDE FIM: еталонна база SHA-256 існує, таймер активний
  [OK]       Rkhunter & ClamAV: бази актуальні (вік: 0 год), pacman-hook активний
  [OK]       Persistence Audit: несанкціонованих змін у таймерах/cron/autostart немає
  [OK]       Backup Verification: Timeshift / Restic готові до відновлення

5. ДОКАЗОВЕ ПОКРИТТЯ (MITRE ATT&CK / NIST CSF / CIS) ТА ШІ-ВЕРДИКТ OLLAMA
  [PASS]     M1026 Access Permissions | M1047 Audit & Monitoring | M1030 Network Segmentation
  [PASS]     M1038 Execution Prevention | M1050 Exploit Protection (KSPP)
  [OK]       Baseline Diff (звірка зі знімком SHA-256): відхилень не виявлено
  [INFO]     Висновок Ollama AI: Усі активні датчики периметра, ядра та DLP відповіли коректно;
             критичних загроз (CRITICAL/HIGH) не зафіксовано.
=========================================================================
МАТРИЦЯ РИЗИКІВ ТА ІНДЕКС ЗАХИЩЕНОСТІ:
  CRITICAL: 0 | HIGH: 0 | MEDIUM: 0 | LOW: 0 | OK: 26
  Configuration Score : ██████████ 100%
  Runtime Security    : ██████████ ~98%
=========================================================================
```
