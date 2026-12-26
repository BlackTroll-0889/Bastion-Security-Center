# 📋 Реальний приклад звіту аудиту (Bastion Security Suite v3.5 & Posture Audit v6.7)

Нижче наведено реальний вивід роботи системи безпеки **Bastion Security Center** на робочій станції Arch Linux (kernel `zen`). Усі персональні ідентифікатори (ім'я користувача, ім'я хоста та IP-адреси активних сесій) знеособлено з міркувань приватності; решта показників, хешів баз даних та результатів перевірок наведені без змін.

```text
=========================================================================
   BASTION LINUX SECURITY FRAMEWORK — POSTURE & DRIFT AUDIT v6.7
=========================================================================
Знімок станом на : 2026-12-26 12:59:12 EET | Uptime: 1 hour, 0 minute
Хост / Ядро      : arch-workstation / 7.3.10-zen1-1-zen | Завантаження: Legacy BIOS

1. ЯДРО, RESTRICTED MODULES ТА ЦІЛІСНІСТЬ ПАКЕТІВ
  [OK]       Lockdown: integrity (активний режим ядра)
  [OK]       Sysctl hardening: 2/1/1/1/0 (kptr/dmesg/bpf/syncookies/suid)
  [OK]       Kernel Hardening+: kexec_load_disabled=1 | restricted kernel modules: 31
  [OK]       Yama ptrace_scope=1 | Мікрокод CPU: 0x6001119
  [OK]       Ядро ОС: запущене ядро (7.3.10-zen1-1-zen) збігається зі встановленими модулями
  [OK]       Package Integrity: критичних підмін бінарних файлів пакетів не виявлено
  [OK]       Package CVE Updates: 0 пакетів до оновлення (за локальною базою pacman/arch-audit)

2. SANDBOX VERIFICATION, ПРОЦЕСИ ТА КОНТРОЛЬ ДОСТУПУ
  [OK]       AppArmor: 156 профілів enforce | обмежено системних процесів: 2
  [OK]       Sandbox Verification: відкритих неізольованих десктоп-програм не виявлено (Firejail=0, Flatpak=5)
  [INFO]     Process Integrity: активних процесів від root: 147 | захищених посилань Firejail: 62
  [OK]       Контроль доступу: Faillock (6 спроб -> блок 10 хв) | Sudo timeout=0
  [OK]       Secret & Privilege Hygiene: права ключів суворі | SUID-бінарників у нормі (22)

3. NETWORK EXPOSURE, ФАЄРВОЛИ ТА DNS
  [OK]       UFW (nftables): активний, incoming=deny, outgoing=deny (UFW_IPV6=no, kern_ipv6_dis=1)
  [OK]       Kernel Kill Switch: IPv4 OUTPUT=DROP (IPv6 вимкнено в ядрі) | маршрут виходу виключно через wg0
  [OK]       VPN Tunnel (WireGuard): активний (wg0, handshake=57s тому)
  [OK]       Network Exposure: 0 зовнішніх слухаючих сокетів (перевірено через ss -lntup)
  [INFO]     LAN Multicast (mDNS): активні локальні сокети (ізольовано UFW)
  [OK]       OpenSnitch: active, DefaultAction=deny (UI підключено; allow=254, deny=22)
  [OK]       DNS-over-TLS: увімкнено (yes/active, сокет 853 очікує)
  [OK]       Plaintext DNS Leak: витоків UDP/TCP 53 повз systemd-resolve не виявлено
  [OK]       Приватність мережі: hBlock (1448901 доменів, вік 0д) | MAC-рандомізація=yes

4. АУДИТ, PERSISTENCE, АНТИВІРУС ТА БЕКАПИ
  [OK]       Auditd: enabled=2, втрат подій=0, правил=20
  [OK]       AIDE FIM: еталонна база існує, таймер активний
  [OK]       Rkhunter: база властивостей існує (pacman-hook активний)
  [OK]       ClamAV: демони активні (вік баз: 0 год)
  [OK]       Persistence Audit: змін не виявлено (таймерів=12 | cron=6 | autostart=17)
  [OK]       Memory Hygiene: застарілих критичних бібліотек у RAM не виявлено
  [OK]       Backup Verification: утиліти=(timeshift,restic) | знімків Timeshift=1

5. ЗДОРОВ'Я СЛУЖБ, ENCRYPTION AUDIT (LUKS/LVM) ТА TCP-СЕСІЇ
  [OK]       Systemd Units: усі критичні сервіси захисту активні
  [HIGH]     Encryption Audit: шар LUKS у дереві диска відсутній | Swap: /dev/zram0 (zram, 10,9G)
  [INFO]     Топологія / : ArchinstallVg-root(lvm/ext4) -> PVs: [sda2(LVM2), sda3(LVM2)] -> disk: sda
  [LOW]      Режим завантаження Legacy BIOS (унеможливлює UEFI Secure Boot)
  [INFO]     Активні TCP-з'єднання на момент знімка (виключно через VPN-інтерфейс wg0):
      [External TCP] browser (PID 5107)         10.x.x.x:36112 -> xxx.xxx.xxx.xxx:443
      [External TCP] browser (PID 5107)         10.x.x.x:41824 -> xxx.xxx.xxx.xxx:443

=========================================================================
МАТРИЦЯ РИЗИКІВ:
  CRITICAL: 0 | HIGH: 1 | MEDIUM: 0 | LOW: 1 | OK: 26
  Assessment Coverage      : 100% (8/8 напрямків аудиту охоплено перевірками)
  Configuration Score      : ████████░░ ~82%
  Runtime Security Score   : █████████░ ~89% (124 / 140 балів)

ЖИВА ТЕЛЕМЕТРІЯ ТА ЗАХИСТ (ПОТОЧНА СЕСІЯ / 24 ГОД):
  • UFW відкинуто пакетів : вхідних=5 | вихідних (Kill Switch)=110
  • OpenSnitch (останні)  : свіжих блокувань у логах немає
  • Події аутентифікації  : невдалих спроб пароля (faillock)=0
=========================================================================

=========================================================================
   BASTION 360° ЛОКАЛЬНА ТЕЛЕМЕТРІЯ ТА ШІ-ІНСПЕКТОР v3.5
=========================================================================
  [Джерело 1] Arch Security Tracker (SYNCED (2444 записів))
  [Джерело 2] Локальний еталон (/var/lib/bastion/baselines/*)
  [Джерело 3] Орієнтири (не сертифікація): MITRE ATT&CK | CIS | KSPP | BSI | NIST
  [Джерело 4] Матриця NIST CSF v1.1 Core (ID/PR/DE/RS/RC): /var/lib/bastion/nist_csf_v1.1.json
-------------------------------------------------------------------------

1. ПАМ'ЯТЬ, ПРОЦЕСИ ТА БІБЛІОТЕКИ (ЗРІЗ /proc ТА БАЗИ SHA-256)
  [OK]         MemfdExec (/proc/*/exe -> memfd:) [MITRE T1620]: не виявлено (0)
  [OK]         SuspChildren (оболонки/мережа під браузерами/PDF) [MITRE T1059.004]: не виявлено (0)
  [OK]         HiddenPIDs (звірка ps проти /proc) [MITRE T1014]: розбіжностей не виявлено (CLEAN)
  [OK]         LD_Preload (/etc/ld.so.preload та env) [MITRE T1574.006]: не виявлено (CLEAN)
  [OK]         NewSUID (/usr/bin,/usr/sbin -4000 проти suid.db) [CIS 6.1.10 | T1548.001]: 0 нових відносно бази

2. ЯДРО ОС, SYSCTL ТА ВРАЗЛИВОСТІ ПАКЕТІВ (ЗРІЗ /proc/sys ТА CVE)
  [OK]         Kernel Tainted (/proc/sys/kernel/tainted) [Kernel.org]: 0 (прапорців забруднення немає)
  [OK]         KSPP Sysctl (kptr_restrict=2, yama=1, unpriv_bpf=1, aslr=2) [KSPP | CIS 1.5.1, 3.3]: відповідає профілю (2 1 1 2)
  [OK]         Package CVEs (arch-audit -u) [CIS 1.9]: 0 пакетів до оновлення
  [OK]         Entropy Pool (/proc/sys/kernel/random/entropy_avail): 256 біт (номінал пулу ядра)

3. МЕРЕЖЕВИЙ ПЕРИМЕТР ТА VPN (ЗРІЗ ss/ip ТА КОНФІГ WIREGUARD)
  [OK]         Promisc Mode (прапорець PROMISC на інтерфейсах ip link) [CIS 3.1 | MITRE T1040]: вимкнено (0)
  [OK]         RawSockets (ss -w -a сирі сокети) [Red Hat | MITRE T1040]: не виявлено активних сокетів (0)
  [OK]         ExtraIfaces (ip link поза lo/en*/wl*/wg0) [CIS 3.1 | MITRE T1572]: не виявлено (None)
  [OK]         NonStdPorts (ss established поза білим списком) [MITRE T1571]: 0 з'єднань поза білим списком
  [OK]         WireGuard (інтерфейс wg0=UP, права wg0.conf=600) [BSI NET.3.3]: активний у межах локальної перевірки

4. АКТИВНІ СЛУЖБИ, ВВІД, ЕКРАН ТА DLP (ЗРІЗ systemd/auditd/DLP)
  [OK]         Guards (systemctl is-active auditd/ufw/opensnitchd/apparmor) [BSI SYS.1.3]: усі 4 служби active
  [OK]         TamperAlerts (ausearch -ts recent 10хв по ключах bastion/identity) [T1562.001]: 0 подій за останні 10 хв
  [OK]         HID_Procs (процеси на /dev/input/event*) [T1056.001]: 2 (systemd-logind, Xorg)
  [OK]         ScreenGrabbers (відомі процеси запису екрану не виявлені у ps) [MITRE T1113]: 0
  [OK]         MIME DLP (демон активний; об'єктів перевірено за цикл: Scanned=0, Blocked=0) [NIST SC-7]
  [INFO]       Журнали подій (різні вікна): auditd(24h)=949 | AppArmor_DENIED(24h)=0 | OpenSnitch_blocks(1h)=0

5. ДОКАЗОВЕ ПОКРИТТЯ ЧЕКЛІСТА BASTION (MITRE MITIGATIONS & NIST / CIS)
  [PASS]       M1026 (Privileged Account Management) [NIST PR.AA-05] -> UID=0 лише root, група wheel=[user], sudo timeout=0
  [PASS]       M1047 (Audit) [NIST PR.PS-04 / DE.CM-03] -> auditd enabled=2 (правила незмінні до ребуту), lost=0, правил=20, права логу=600 root:root
  [PARTIAL]    M1050 (Exploit Protection) [CIS 1.5 / KSPP] -> kptr_restrict=2, yama.ptrace_scope=1, ASLR=2 (не виключає 0-day)
  [PARTIAL]    M1038 (Execution Prevention) [NIST PR.PS-05] -> AppArmor enforce=156 профілів
  [PARTIAL]    M1030 (Network Segmentation) [BSI NET.3.3] -> UFW deny in/out + wg0=UP
  [PARTIAL]    M1051 (Update Software) [NIST ID.RA-01] -> Локальний облік CVE (2444 записів Arch Security Tracker)

6. ВЕРДИКТ ШІ-ІНСПЕКТОРА ТА РЕАГУВАННЯ (OLLAMA + SOAR)
  [OK]         Baseline Diff (звірка зі знімком SHA-256) [NIST CM-3]: відхилень не виявлено
  [INFO]       Висновок ШІ (Deterministic + Ollama Auditor): Усі активні датчики та бази відповіли коректно;
               виявлено 2 категорії попереджень (відсутній LUKS2; Legacy BIOS + IOMMU OFF).
  [INFO]       Рекомендована перевірка (SOAR): modinfo vsock && rmmod vsock
  [INFO]       Архів звіту (SHA-256): /home/user/bastion-proof/ai_reports/bastion360_report.{md,json,txt,html} [SHA-256]

  [ПРОЗОРИЙ СТАТУС ЛОКАЛЬНИХ ДЖЕРЕЛ ДАНИХ]:
    • MITRE ATT&CK STIX 2.1 (Enterprise)  : ПОВНА БАЗА (53982 КБ, 26699 STIX-об'єктів)   | SHA256: 539a843a7b53ed97...
    • MITRE ATT&CK STIX 2.1 (ICS Assets)  : ПОВНА БАЗА (5167 КБ, 2570 STIX-об'єктів)     | SHA256: 3f6448369f9135ad...
    • NIST CSF v1.1 Local Mapping         : ВИТЯГ МАПІНГУ (662 Б; 5 функцій CSF -> модулі ПК) | SHA256: baf094306a7ad618...
    • Arch Security Tracker Summary       : ЗВЕДЕНИЙ ІНДЕКС (161 Б; SYNCED (2444 записів)) | SHA256: e546ae5e9cd960e6...
    • PDF Frameworks Registry             : РЕЄСТР PDF (1326 Б; 7 файлів у /var/lib/bastion/frameworks) | SHA256: b5f692b5b8b59cba...
    • Local Kernel Modules Baseline       : ЕТАЛОННИЙ СПИСОК (1139 Б; 107 рядків)        | SHA256: 48d3c7c2c647ebac...
=========================================================================
```

*Примітка: Смуги та індекси — візуалізація внутрішньої методики оцінки Bastion Security Center; звіт не є незалежною сертифікацією.*
