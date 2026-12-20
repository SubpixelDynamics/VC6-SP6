# VC6 SP6

Private x86 command-line build tools for licensed use. This is a project-specific
subset of the local Visual C++ 6.0 SP6 installation, with the original headers,
selected release libraries, build tools and MSPDB60.DLL. It excludes the IDE,
debug runtimes and the original machine-specific VCVARS32.BAT.

| Component | File version |
| --- | --- |
| CL.EXE | 12.00.8804.0 |
| C1XX.DLL and C2.DLL | 12.00.9782.0 |
| LINK.EXE | 6.00.8447.0 |
| MSPDB60.DLL | 6.00.8168.0 |

## Use

From a Windows command prompt at the checkout root, run

```bat
call activate.cmd
call ci\test.cmd
```

Activation sets CIFVSDIR to this checkout and configures PATH, INCLUDE and LIB
in the current command prompt. Existing CIFDrv build scripts can instead set
CIFVSDIR to the absolute checkout path directly.

## Validation

Pushes to main and manual runs verify files.sha256 with Python 3, then build
and run x86 C++ exception tests with /MT and /MD on Windows Server 2022.
The toolchain does not need access to other repositories. The checks require
no game files. Generated binaries stay in the ignored build directory.

Pin consumers to a reviewed commit. When updating, review the payload and
manifest together and update the UE1-SDK workflow pin after validation.

## Access

Microsoft owns the toolchain. The SP6 addendum and redistribution list are
preserved under notices. The underlying product licence also applies.
Restrict access to licensed use. Do not publish the checkout, cache it in
public workflows or include the toolchain in build artifacts.
