# MobKillCounter
[![Version](https://img.shields.io/github/v/release/pumpan/MobKillCounter?color=blue&label=version)](https://github.com/pumpan/MobKillCounter/releases)
![WoW Version](https://img.shields.io/badge/WoW-1.12.1-ff69b4)
![License](https://img.shields.io/badge/license-MIT-green)
[![Downloads](https://img.shields.io/github/downloads/pumpan/MobKillCounter/total?color=success&label=downloads)](https://github.com/pumpan/MobKillCounter/releases)


<a href="https://www.paypal.com/donate/?hosted_button_id=JCVW2JFJMBPKE" target="_blank">
    <img src="https://www.paypalobjects.com/en_US/i/btn/btn_donate_LG.gif" 
         alt="Donate with PayPal" style="border: 0;">
</a>
<a href="https://www.paypal.com/donate/?hosted_button_id=JCVW2JFJMBPKE" target="_blank">
    💙 Support development – Buy me a coffee
</a>

## 📋 Table of Contents
- [Overview](#overview)
- [Features](#features)
- [Installation](#installation)
- [Usage](#usage)
- [Compatibility](#compatibility)
- [License](#license)

## 📝 Overview

**MobKillCounter** tracks how many times you have killed each mob in **World of Warcraft 1.12.1**.

The addon automatically counts mob kills and displays the information directly:
- In the **tooltip** when hovering over a mob
- On the **Target Frame** when you target a mob

All data is saved between sessions using `MobKillCounterDB`.

<p align="center">
  <img src="MobKillCounter/screenshot.jpg" alt="Mob Kill Counter Tooltip" width="600">
</p>

This addon is written **exclusively for the WoW 1.12.1 API** and avoids modern functions to ensure full Vanilla compatibility.

## ✨ Features

- **Automatic Kill Tracking**
  - Counts kills from combat log messages
  - Supports multiple Vanilla kill message formats
  - Persists data across sessions

- **Tooltip Integration**
  - Shows total kills when hovering over a mob
  - Clean and simple tooltip line

- **Target Frame Display**
  - Displays kill count directly under the target name
  - Updates instantly when changing targets

- **Lightweight & Efficient**
  - No configuration required
  - No slash commands
  - Minimal performance impact

## 🛠️ Installation

1. **Download the Addon:**  
   👉👉👉 [![⬇ DOWNLOAD](https://img.shields.io/github/downloads/pumpan/MobKillCounter/total?style=for-the-badge&color=00b4d8&label=⬇+DOWNLOAD)](https://github.com/pumpan/MobKillCounter/releases) 👈👈👈

2. **Extract Files:**  
   - Extract the contents to your WoW addons directory:
     ```
     World of Warcraft/Interface/AddOns
     ```
   - Make sure the folder name is `MobKillCounter`.

3. **Enable the Addon:**  
   - Launch WoW and go to the AddOns menu from the character selection screen.  
   - Ensure that the addon is enabled in the list.

4. **Having installation issues?**
   - 📘 [How to install addons](https://github.com/pumpan/howtoinstalladdons/wiki)

## 🚀 Usage

1. Kill mobs as usual
2. Hover over a mob to see:
   - **Kills: X** in the tooltip
3. Target a mob to see:
   - **Kills: X** displayed under the target name
4. Kill counts are saved automatically and persist between sessions

## 🔌 Compatibility

- ✅ WoW 1.12.1 (Vanilla)
- ✅ All zones and mobs
- ✅ Works with pfUI and default UI

## 📜 License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

💙 Contributions and feedback are welcome!
