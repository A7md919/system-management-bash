# 🐧 Linux System Management Tool

```
  ___   _   _  _   _   _   _    _   _   _ 
 / _ \ | | | || | | | | | | |  | | | | | |
/ /_\ \| |_| || |_| | | | | |  | |_| |_| |
|  _  ||  _  ||  _  | | | | |  |  _  _  _|
|_| |_||_| |_||_| |_| |_| |_|  |_| |_| |_|

   Ahmed Ali Ahmed
   System Management Tool
```

---

## 📋 Features

```
┌─────────────────────────────────────────┐
│   SYSTEM MANAGEMENT TOOL MENU           │
├─────────────────────────────────────────┤
│                                         │
│  👤 User Management                     │
│     • Add User                          │
│     • Delete User                       │
│     • Modify User (Add to sudo)         │
│                                         │
│  👥 Group Management                    │
│     • Add Group                         │
│     • Delete Group                      │
│                                         │
│  🚀 Easy-to-use CLI Interface           │
│     • Interactive menu system           │
│     • Error handling & feedback         │
│     • Root access required              │
│                                         │
└─────────────────────────────────────────┘
```

---

## 🎯 Workflow

```
START
  │
  ├─→ Check Root Access
  │    └─→ Display Main Menu
  │        │
  │        ├─→ User Management
  │        │   ├─→ Add User (useradd)
  │        │   ├─→ Delete User (userdel)
  │        │   └─→ Modify User (usermod)
  │        │
  │        ├─→ Group Management
  │        │   ├─→ Add Group (groupadd)
  │        │   └─→ Delete Group (groupdel)
  │        │
  │        └─→ Exit
  │
  └─→ END
```

---

## 💡 Key Highlights

| Feature | Description |
|---------|-------------|
| **Language** | Bash / Shell Script |
| **Requirement** | Root/Sudo Access |
| **Purpose** | Linux User & Group Management |
| **Interface** | Interactive CLI Menu |
| **Operations** | CRUD (Create, Read, Update, Delete) |

---

## 🚀 Quick Start

```bash
# Make script executable
chmod +x system_management.sh

# Run as root
sudo bash system_management.sh
```

---

**Author:** Ahmed Ali Ahmed  
**Status:** ✅ Production Ready
