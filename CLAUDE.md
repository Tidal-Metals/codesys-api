# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a CODESYS REST API wrapper that provides HTTP endpoints for interacting with CODESYS automation software. The system maintains a persistent CODESYS session and exposes RESTful API endpoints for project management, POU operations, and script execution.

## Development Commands

### Starting the Server
- **Main server**: `python HTTP_SERVER.py` or `run_server.bat`
- **Alternate port without editing files**: `python -c "import server_config; import HTTP_SERVER; server_config.SERVER_PORT = 8081; HTTP_SERVER.SERVER_PORT = 8081; HTTP_SERVER.run_server()"`
- **Test server** (no CODESYS): `python test_server.py` or `run_test_server.bat`
- **Debug mode**: Use `simple_test.bat` for interactive debugging and testing
- After the HTTP server is up, start the real persistent CODESYS session with `POST /api/v1/session/start`

### Testing
- **Example client**: `python example_client.py` (demonstrates full workflow)
- **Simple API client**: `python simple_api_client.py`
- **Debug scripts**: `python simplified_debug.py` (comprehensive diagnostics)

### Installation
- **Install as service**: `install.bat` (requires admin privileges)
- **Start manually**: `start_server.bat`
- **Uninstall service**: `uninstall.bat`

## Architecture

### Core Components

1. **HTTP_SERVER.py** - Main HTTP server (Python 3)
   - REST API endpoints (`/api/v1/`)
   - Authentication with API keys
   - CODESYS process management
   - Request/response handling

2. **PERSISTENT_SESSION.py** - CODESYS script runner (Python 2.7/IronPython)
   - Runs inside CODESYS environment
   - Maintains persistent session state
   - Executes CODESYS operations via scriptengine module
   - File-based communication with HTTP server

### Communication Pattern
- HTTP server writes request files to `requests/` directory
- PERSISTENT_SESSION.py monitors requests and processes them
- Results written to `results/` directory
- HTTP server reads results and returns to client

### Key Directories
- `requests/` - Incoming API requests (JSON files)
- `results/` - Operation results (JSON files)
- `ScriptLib/Stubs/scriptengine/` - CODESYS API type stubs and documentation

## PLC Program Architecture

Before writing PLC Structured Text or a generator that produces it from config sheets, read
`docs/plc-architecture-for-agents.md`: the invariants every program keeps, the generator workflow and the
CODESYS facts that cost time. The compiled reference skeleton is `examples/plc_architecture/`.

## Modbus Bench

Before testing or changing the PLC, gateways, RS485 simulators or COM ports, read
`docs/modbus-bench.md`. It covers topology, port ownership, safe API/IDE restarts and verified
limits. Other agents may be running tests; never open a COM port the simulator manager owns.

## Field PLCs

Before opening a `.project` downloaded from a site, or logging in to a site PLC (DEH at 10.2.40.30), read
`docs/field-plc-projects.md`: read-only first, rebinding the gateway, reading Modbus state online, and
which configuration edits are safe by script.

## Python Version Compatibility

- **HTTP_SERVER.py**: Python 3.x only
- **PERSISTENT_SESSION.py**: Python 2.7/IronPython (CODESYS requirement)
- **Client scripts**: Python 3.x compatible
- **Test/debug scripts**: Python 3.x

## Configuration

### Server Settings (`server_config.py`)
```python
SERVER_HOST = '0.0.0.0'
SERVER_PORT = 8080
CODESYS_PATH = r"C:\Program Files\CODESYS 3.5.22.10\CODESYS\Common\CODESYS.exe"
CODESYS_PROFILE = "CODESYS V3.5 SP22 Patch 1"
```
On a machine with another CODESYS install, set the `CODESYS_PATH` and `CODESYS_PROFILE` environment variables
before starting the server instead of editing the file (`tools/field_plc/` takes `FIELD_CODESYS` /
`FIELD_PROFILE`).

### API Keys
- Stored in `api_keys.json`
- Default key: "admin"
- Header format: `Authorization: ApiKey YOUR_API_KEY`
- From the Claude VM or the LAN: `http://192.168.50.108:8081/api/v1/`, no tunnel needed; fetching the key over
  `ssh bench` is in `docs/modbus-bench.md`

## API Endpoints Structure

All endpoints prefixed with `/api/v1/`:

- **Session**: `/session/{start,stop,status,restart}`
- **Project**: `/project/{create,open,save,close,compile,list}`
- **POU**: `/pou/{create,code,list}`
- **Script**: `/script/execute`
- **System**: `/system/{info,logs}`
- **Bench**: `/bench`, `/bench/reservations`, `/jobs`, `/inventory/{adapters,gateways}`, `/plc/online/{read,write,watch,diagnostics}`, `/plc/app/{start,stop}` (routes in `api_bench_handlers.py`)

## Development Notes

### When Adding New Endpoints
1. Add handler in `HTTP_SERVER.py` route_request method
2. Add corresponding operation in `PERSISTENT_SESSION.py`
3. Update API documentation in README.md
4. Test with both `example_client.py` and direct HTTP calls

### CODESYS Script Development
- Use Python 2.7 syntax in PERSISTENT_SESSION.py
- Import `scriptengine` module for CODESYS operations
- Reference type stubs in `ScriptLib/Stubs/scriptengine/` for API documentation
- Test scripts with `debug_codesys_path.py` before integration

### File Communication Protocol
- Request files: UUID-named JSON files in `requests/`
- Result files: Corresponding UUID-named JSON files in `results/`
- Status tracking via `session_status.json`
- Termination via `terminate.signal` file
- `PERSISTENT_SESSION.py` is the script passed to CODESYS via `--runscript=...`

### Error Handling
- Server logs to `codesys_api_server.log`
- Session logs to `session.log`
- Use timeout of 120 seconds for script execution
- Check directory permissions before file operations
