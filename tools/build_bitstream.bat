@echo off
rem Builds the Microbee core's bitstream on Windows: host\build\microbee_mono.bit, with timing.rpt beside it.
rem Needs Vivado 2022.2 with Artix-7 support, and Git for Windows (its sha256sum is used by tools\vivado_lib.tcl).
rem Set VIVADO_DIR or GIT_USR_BIN first if yours are not in the default places.
setlocal
if "%VIVADO_DIR%"=="" set "VIVADO_DIR=C:\Xilinx\Vivado\2022.2"
if "%GIT_USR_BIN%"=="" set "GIT_USR_BIN=C:\Program Files\Git\usr\bin"
if not exist "%VIVADO_DIR%\settings64.bat" (echo Vivado not found in "%VIVADO_DIR%": set VIVADO_DIR & exit /b 1)
call "%VIVADO_DIR%\settings64.bat"
set "PATH=%PATH%;%GIT_USR_BIN%"
cd /d "%~dp0.."
if not exist host\build mkdir host\build
cd host
set TRX_BUILD=build
set TRX_FEATURES=jtag
set TRX_DEFS=
set TRX_STOP=
if "%TRX_VIVADO_THREADS%"=="" set TRX_VIVADO_THREADS=6
call vivado -mode batch -nojournal -log build\vivado.log -source ../cores/microbee/mono/build_mono.tcl
if errorlevel 1 exit /b 1
if not exist build\microbee_mono.bit (echo no bitstream was written & exit /b 1)
findstr /b /c:"=== impl pass" /c:"=== kept" /c:"=== bitstream" build\vivado.log
endlocal
