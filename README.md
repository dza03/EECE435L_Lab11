# EECE 435L – Lab 11: Configuration and Deployment Tools

**Author:** Dina Abi Akar

A "Hello, World" application that prints

```
Hello, World from Dina_AbiAkar!
```

It is packaged as:

| Package | File | Tool |
|---|---|---|
| Windows Installer | `helloworld_Dina_AbiAkar.msi` | WiX Toolset v5 |
| Debian package | `helloworld_Dina_AbiAkar.deb` | `dpkg-deb` |
| RPM package (optional part) | `helloworld-1.0-1.fc41.x86_64.rpm` | `rpmbuild` |

## Repository layout

```
.
├── README.md                 <- this file (also shipped inside the packages)
├── DISCUSSION.md             <- answers to the lab's discussion questions
├── docs/
│   └── user_guide.txt        <- help document / user guide (shipped inside the packages)
├── windows/
│   ├── helloworld.cpp        <- C++ source for Windows
│   ├── Product.wxs           <- WiX installer definition
│   └── License.rtf           <- license text shown by the installer wizard
├── linux/
│   ├── helloworld.c          <- C source for Linux
│   ├── control               <- DEBIAN/control metadata file
│   ├── build_deb.sh          <- script that compiles + builds the .deb
│   ├── helloworld.spec       <- RPM SPEC file (optional part)
│   └── build_rpm.sh          <- script that compiles + builds the .rpm
├── packages/                 <- built .msi, .deb, .rpm and source.zip
└── screenshots/              <- proof of creation / installation / execution
```

---

## 1. Windows (C++ → .exe → .msi)

### Requirements
* A C++ compiler: MinGW-w64 `g++` (or Visual Studio's `cl`)
* WiX Toolset v5 (`dotnet tool install --global wix --version 5.0.2`)

### Compile and run

```powershell
cd windows
g++ -O2 -s -static -static-libgcc -static-libstdc++ -o helloworld.exe helloworld.cpp
.\helloworld.exe
```

With Visual Studio instead: `cl /EHsc /O2 helloworld.cpp /Fe:helloworld.exe`

### Build the MSI

```powershell
cd windows
wix extension add -g WixToolset.UI.wixext/5.0.2
wix build Product.wxs -arch x64 -ext WixToolset.UI.wixext -o ..\packages\helloworld_Dina_AbiAkar.msi
```

### Install, run, uninstall

```powershell
msiexec /i packages\helloworld_Dina_AbiAkar.msi          # wizard
msiexec /i packages\helloworld_Dina_AbiAkar.msi /qb      # basic UI (progress bar only)
helloworld                                                # in a NEW terminal
msiexec /x packages\helloworld_Dina_AbiAkar.msi          # uninstall
```

The installer places:

| What | Where |
|---|---|
| `helloworld.exe`, `README.md`, `user_guide.txt` | `C:\Program Files\HelloWorld_Dina_AbiAkar\` |
| Shortcuts "Hello World (Dina AbiAkar)" and "User Guide" | Start menu |
| Install folder appended to the system `PATH` | Environment variables |

---

## 2. Debian / Ubuntu (C → ELF binary → .deb)

### Requirements
```bash
sudo apt update
sudo apt install build-essential dpkg-dev
```

### Compile and run
```bash
cd linux
gcc -Wall -O2 -o helloworld helloworld.c
./helloworld
```

### Build the .deb
Either run the script:
```bash
cd linux
bash build_deb.sh
```
or do it by hand:
```bash
cd linux
gcc -Wall -O2 -o helloworld helloworld.c
mkdir -p helloworld_Dina_AbiAkar/DEBIAN
mkdir -p helloworld_Dina_AbiAkar/usr/local/bin
mkdir -p helloworld_Dina_AbiAkar/usr/share/doc/helloworld
cp helloworld                helloworld_Dina_AbiAkar/usr/local/bin/
cp ../README.md              helloworld_Dina_AbiAkar/usr/share/doc/helloworld/
cp ../docs/user_guide.txt    helloworld_Dina_AbiAkar/usr/share/doc/helloworld/
cp control                   helloworld_Dina_AbiAkar/DEBIAN/control
dpkg-deb --root-owner-group -b helloworld_Dina_AbiAkar      # -> helloworld_Dina_AbiAkar.deb
```

### Inspect, install, run, uninstall
```bash
dpkg-deb -I helloworld_Dina_AbiAkar.deb     # metadata (control file)
dpkg-deb -c helloworld_Dina_AbiAkar.deb     # file list
sudo dpkg -i helloworld_Dina_AbiAkar.deb
dpkg -l | grep helloworld
helloworld
sudo dpkg -r helloworld
```

---

## 3. Fedora / CentOS (optional: .rpm)

```bash
sudo dnf install gcc rpm-build      # or: sudo yum install gcc rpm-build
cd linux
bash build_rpm.sh                   # -> ~/rpmbuild/RPMS/x86_64/helloworld-1.0-1.fc41.x86_64.rpm
sudo rpm -i ~/rpmbuild/RPMS/x86_64/helloworld-1.0-1*.rpm
helloworld
```
