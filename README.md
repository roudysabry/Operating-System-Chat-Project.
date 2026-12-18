# Operating System Chat Project

A Windows desktop chat application for an Operating Systems course project. The integrated implementation is in the repository root and provides two communication backends behind one C++17 interface and a Qt 6 GUI.

## Communication modes

- **Socket Chat** uses TCP through Winsock2. A host runs an embedded server, and clients connect using the host computer's IPv4 address and port. This supports communication across computers on the same network.
- **Shared Memory Chat** exchanges messages between local processes through a named Windows memory mapping. A semaphore protects the shared ring buffer, and an event helps stop a waiting receiver. This mode is for processes on the same computer.

## Source layout

- `Common/` - shared `IChatSystem` contract.
- `SocketChat/` - TCP client, embedded server, message framing, and peer broadcasting.
- `SharedMemoryChat/` - memory mapping, ring buffer, semaphore, and stop event.
- `GUI/` - Qt window, background `ChatWorker`, and message bubbles.
- `Tests/` - integration and interface-contract tests.
- `CMakeLists.txt` - CMake project for the integrated GUI and test targets.
- `OS_Chat_System.pro` - Qt Creator qmake project.
- `build_and_test.bat` - Windows build, test, and launch script.
- `Run_OSChat.bat` - launches the built GUI from `dist/`.

The root-level CMake project is the consolidated build entry point.

## Requirements

- Windows
- Qt 6 MinGW kit and its matching C++17 compiler
- Qt 6 Widgets
- CMake and Ninja
- Winsock2 (linked by CMake on Windows)

## Build and run

Add CMake, Ninja, the matching MinGW compiler, and the Qt 6 MinGW bin directory (containing `windeployqt.exe`) to PATH. Run `build_and_test.bat` from the repository root. It builds the GUI and tests, runs CTest, deploys the Qt runtime to `dist/`, and launches the GUI. Use `build_and_test.bat --no-launch` to skip launching the GUI.

Alternatively, from a terminal that can locate Qt 6:

```powershell
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build
ctest --test-dir build --output-on-failure
```

Open `OS_Chat_System.pro` in Qt Creator to build the GUI with qmake instead.

## Two-computer socket demonstration

1. Start the host application and connect it to `127.0.0.1` on the selected port. This starts the embedded server when no local server is already running.
2. On the second computer, enter the host computer's LAN IPv4 address and the same port. Allow the application through Windows Firewall on a private network if prompted.
3. Send messages in both directions.

For Shared Memory, open two application instances on the same computer, select Shared Memory in both, and connect.

