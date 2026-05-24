# Scripts Structure

Place these folders inside the root of your project:

password_generator_app_v1/
├── scripts/
│   ├── cleanup.ps1
│   ├── build.ps1
│   ├── rebuild.ps1
│   └── rebuild.bat

## Usage

### Cleanup

From project root:

```powershell
.\scripts\cleanup.ps1
```

### Build

```powershell
.\scriptsuild.ps1
```

### Rebuild

Run the complete local workflow:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\rebuild.ps1
```

Or:

```powershell
.\scripts\rebuild.bat
```

This will:

- Clean the project
- Remove old local installations
- Run tests
- Build distributions
- Validate packages
- Reinstall the latest local build
