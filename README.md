# OS Chat System

A Windows desktop chat application for an Operating Systems course project. It provides two message-transport backends behind one C++17 interface and a Qt 6 graphical interface.

## Communication modes

- **Socket Chat** uses TCP through Winsock2. The embedded server accepts clients and broadcasts complete newline-framed messages to other connected clients. A client on another computer connects to the host computer's IPv4 address and port.
- **Shared Memory Chat** exchanges messages between local processes through a named Windows memory mapping. A semaphore protects the shared ring buffer, and an event helps stop a waiting receiver. This mode is for processes on the same computer.

## Project structure

- `Common/` - common `IChatSystem` contract.
- `SocketChat/` - TCP client, embedded server, message framing, and peer broadcasting.
- `SharedMemoryChat/` - memory mapping, ring buffer, semaphore, and stop event.
- `GUI/` - Qt window, background `ChatWorker`, and message bubbles.
- `Tests/` - integration and interface-contract tests.

## Requirements

- Windows
- C++17 compiler compatible with the installed Qt toolchain
- Qt 6 with Widgets
- CMake and Ninja
- Winsock2 (`ws2_32`, linked by CMake on Windows)

## Build and test

Run `build_and_test.bat` from this folder. It configures and builds the GUI and test targets, creates `dist/` when needed, copies the executables there, runs CTest, and launches the GUI.

The build can also be configured with CMake from a terminal that can locate Qt 6:

```powershell
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build
ctest --test-dir build --output-on-failure
```

Open `OS_Chat_System.pro` in Qt Creator to build the GUI with qmake instead.

## Run a network demonstration

1. Start the host application and connect it to `127.0.0.1` on the selected port. This starts the embedded server when no local server is already running.
2. On the second computer, use the host computer's LAN IPv4 address and the same port. Allow the application through Windows Firewall on a private network if prompted.
3. Send a message in each direction.

For Shared Memory, open two application instances on the same computer, choose Shared Memory in both, and connect.

## Notes

The course report, student IDs, screenshots, portable executable bundle, and demonstration videos are kept separately from this source repository. The repository contains the source code and build instructions.
