# GeoHUD

A lightweight FiveM Lua client script that displays player coordinates with real-time GUI overlay and chat commands.

## Features

- **Chat Commands**: `/coords vec3` and `/coords vec4` for instant coordinate output
- **Real-time GUI Overlay**: Toggleable coordinate display in top-left corner
- **Clean UI Design**: GTA-style interface using native DrawRect and text functions
- **Live Updates**: Coordinates update continuously when overlay is enabled
- **Client-Side Only**: Lightweight script that runs entirely on the client
- **Developer Friendly**: Perfect for mapping, building, and navigation

## Installation

1. Download the latest release
2. Extract the files to your FiveM server's resources folder
3. Add `ensure geohud` to your `server.cfg`
4. Restart your server

## Usage

### Player Commands
- `/coords vec3` - Print current coordinates as vector3(x, y, z)
- `/coords vec4` - Print current coordinates as vector4(x, y, z, heading)
- `/togglecoords` - Toggle real-time coordinate overlay on/off

### GUI Overlay

The overlay displays in the top-left corner and shows:
- **X Coordinate**: East/West position
- **Y Coordinate**: North/South position
- **Z Coordinate**: Height/Elevation
- **Heading**: Direction player is facing (0-360 degrees)

### Use Cases

- **Map Development**: Get precise coordinates for object placement
- **Navigation**: Share locations with other players
- **Building**: Position structures accurately
- **Scripting**: Gather coordinate data for development

## Requirements

- FiveM Server
- No additional dependencies required

## License

This project is open source and available under the MIT License.
