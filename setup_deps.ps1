$libsDir = "C:\Users\Петр\Desktop\AxArenda\AxSystem\client_app\libs"

# Clean old libs (Asio/WebSocketpp not needed anymore)
Remove-Item -Recurse -Force "$libsDir\asio" -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force "$libsDir\websocketpp" -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force "$libsDir\ixwebsocket" -ErrorAction SilentlyContinue

# Create directories
New-Item -ItemType Directory -Force -Path "$libsDir\json\include\nlohmann"
New-Item -ItemType Directory -Force -Path "$libsDir\ixwebsocket"

# 1. Download IXWebSocket
Write-Host "Downloading IXWebSocket..."
$ixUrl = "https://github.com/machinezone/IXWebSocket/archive/refs/tags/v11.4.4.zip"
$ixZip = "$libsDir\ix.zip"
Invoke-WebRequest -Uri $ixUrl -OutFile $ixZip
Expand-Archive -Path $ixZip -DestinationPath "$libsDir\ix_temp" -Force
Copy-Item -Recurse -Path "$libsDir\ix_temp\IXWebSocket-11.4.4\*" -Destination "$libsDir\ixwebsocket"
Remove-Item -Recurse -Force "$libsDir\ix_temp"
Remove-Item -Force $ixZip

# 2. Download JSON
Write-Host "Downloading JSON..."
$jsonUrl = "https://github.com/nlohmann/json/releases/download/v3.11.3/json.hpp"
Invoke-WebRequest -Uri $jsonUrl -OutFile "$libsDir\json\include\nlohmann\json.hpp"

Write-Host "Dependencies downloaded."
