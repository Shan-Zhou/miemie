# miemie

🐐

## Build

At this moment it is easier to build with Zig 0.15.2 because the Resource Compiler in nightly build is broken.
Of course you can always embed `app.manifest` with MSVC toolchain but currently there is no plan to use features in Zig 0.16.0

```pwsh
zig build -Doptimize=ReleaseSmall
```

App resources are managed by PRI. `makepri` must be available before running the scripts; otherwise it will try to enter VS Developer shell.

Use the following script to update resources:
```pwsh
.\update-resources.ps1
```

If it has not been installed yet, then just install with
```pwsh
Add-AppPackage -Register .\zig-out\bin\AppxManifest.xml
```

## Debug

Don't run the .exe directly because it cannot load resources. Open the app from Start Menu and attach debugger then.
