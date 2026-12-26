⚡ BASTION SECURITY CENTER — Black Troll AI Edition (v1.0 | 23.12.2026)

### 🖥️ Головне вікно (1-Клік Аудит)
![Bastion Security Center Main](bastion_main.png)

### ⚡ Події та Агресивний режим
![Bastion Events & Aggressive Mode](bastion_events.png)







========================================================================

1. СУТЬ ПРОГРАМИ ТА ДЛЯ ЧОГО ВОНА ПОТРІБНА:
Bastion Security Center — нативний графічний центр кібербезпеки та аудиту Linux (Arch, Ubuntu/Debian, Fedora).
Він дозволяє в один клік перевірити захист ядра, мережі та системних файлів, контролювати події безпеки в реальному часі, створювати резервні знімки SHA-256 та аналізувати звіти локальним ШІ без передачі даних у хмару.

2. ЯК ПРАЦЮЄ ПРОГРАМА:
- 1-Клік Аудит: сканує параметри ядра, служби, відкриті порти та цілісність системи, формуючи оцінку безпеки.
- Події та Агресивний режим: стежить за системними журналами й миттєво попереджає про критичні загрози (HIGH/CRITICAL).
- Мережа та Карта: відображає активні з'єднання, статус VPN (WireGuard) та мережевий радар.
- Резервні копії SHA-256: робить знімки конфігурації з криптографічною перевіркою автентичності.
- Локальний ШІ Ollama: через http://localhost:11434 аналізує логи та дає поради щодо посилення захисту.

3. ВАЖЛИВО — ЯК САМОСТІЙНО ДОДАТИ 12 ДЖЕРЕЛ МЕТРИК:
Через ліцензійні обмеження сторонніх стандартів таблиця метрик у відкритому релізі порожня.
Після встановлення відкрийте вкладку «⚙️ Повні Налаштування» -> таблиця метрик і додайте 12 власних баз та стандартів перевірки вручну (наприклад: MITRE ATT&CK, CIS Linux Benchmarks, KSPP, NIST CSF, BSI IT-Grundschutz, Arch Security Tracker, DISA STIG, OpenSCAP, CISA KEV, ANSSI-BP-028, OpenSSF Best Practices, NIST NVD).

4. ЯК УВІМКНУТИ ШІ-АНАЛІЗ (OLLAMA):
1) Встановіть локальний сервер Ollama (https://ollama.com) та завантажте модель: ollama pull llama3.2
2) Запустіть службу: ollama serve
3) У програмі відкрийте вкладку «🤖 ШІ-Вердикт (Ollama)», натисніть «🔄 Моделі Ollama» та «🦙 Аналіз звіту через Ollama AI».

5. ШВИДКЕ КОПІЮВАННЯ РЕЛІЗУ (ВСТАНОВЛЕННЯ):
git clone https://github.com/BlackTroll-0889/Bastion-Security-Center.git && cd Bastion-Security-Center && chmod +x install.sh && ./install.sh

🖤 Про нас — Black Troll AI:
Незалежна команда ентузіастів та ШІ-розробників Black Troll AI, яка створює швидкі та зручні нативні програми для Linux.
💛 Підтримка проєкту (Donations): проєкт розвивається виключно за ваші донати.
📧 Пошта: bastionsecc@proton.me
💳 IBAN: UA653052990262066400945419489


### 📋 Документація та приклади
* 📖 **[Опис простою мовою для новачків: для чого програма, що робить і як працює (TXT)](BASTION_DLYA_NOVACHKIV_UA.txt)**

* [Переглянути повний знеособлений зразок звіту Bastion 360° та Posture Audit](SAMPLE_AUDIT_REPORT.md)


### 🖤 Екосистема програм від Black Troll AI
* ⚡ **[MAXI Player (Linux)](https://github.com/BlackTroll-0889/MAXI-Player)** — нативний аудіоплеєр із 10-смуговим еквалайзером, режимом «БАХ-БАХ», 40+ скінами та PipeWire-спектром.
* 🪟 **[MAXI Player (Windows x64)](https://github.com/BlackTroll-0889/MAXI-Player-Windows)** — автономний портативний `.exe` для Windows 10/11 із живим аналізатором WASAPI Loopback.
* 📺 **[MAXI-TV Player](https://github.com/BlackTroll-0889/MAXI-TV-Player)** — легкий IPTV-плеєр для Linux із апаратним прискоренням VA-API / NVDEC.

## 📦 Готові пакунки (Releases)

Завантажте готовий інсталятор для вашої системи зі сторінки **Releases**:
- **Ubuntu / Debian:** `sudo apt install ./bastion-security-center_1.0.0_amd64.deb`
- **Fedora / RedHat:** `sudo dnf install ./bastion-security-center-1.0.0-1.*.x86_64.rpm`
- **Arch Linux / Manjaro:** `sudo pacman -U ./bastion-security-center-1.0.0-1-any.pkg.tar.zst`
