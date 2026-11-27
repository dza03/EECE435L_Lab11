Name:           helloworld
Version:        1.0
Release:        1%{?dist}
Summary:        A simple Hello World application
License:        GPL
URL:            https://github.com/dza03/EECE435L_Lab11
Source0:        %{name}-%{version}.tar.gz
BuildRequires:  gcc

# This is a compiled C program, so the package is architecture-specific
# (x86_64), not "noarch".
# The binary is tiny and built without debug info, so skip the -debuginfo package.
%global debug_package %{nil}

%description
Prints "Hello, World from Dina_AbiAkar!" to the console.
Built for EECE 435L Lab 11 (Configuration and Deployment Tools).

%prep
# Unpack Source0 (helloworld-1.0.tar.gz) and cd into helloworld-1.0/
%setup -q

%build
gcc -Wall -O2 -o helloworld helloworld.c

%install
mkdir -p %{buildroot}/usr/local/bin
mkdir -p %{buildroot}/usr/share/doc/%{name}
install -m 0755 helloworld     %{buildroot}/usr/local/bin/helloworld
install -m 0644 README.md      %{buildroot}/usr/share/doc/%{name}/README.md
install -m 0644 user_guide.txt %{buildroot}/usr/share/doc/%{name}/user_guide.txt

%files
/usr/local/bin/helloworld
/usr/share/doc/%{name}/README.md
/usr/share/doc/%{name}/user_guide.txt

%changelog
* Sat Nov 28 2026 Dina Abi Akar <dza03@mail.aub.edu> - 1.0-1
- Initial package
