@echo off
setlocal enabledelayedexpansion

:: 94 ascii
set "chars=abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789~#$&*()_+=-{}[]|:;<>,.?/^!"

echo.

for /L %%p in (1,1,20) do (
    call :generate result len
    echo :   !result!
)

echo.
endlocal
pause
exit /b

:generate
set /a r_len=(%RANDOM% %% 9) + 8
set "str="

for /L %%i in (1,1,%r_len%) do (
    set /a idx=!RANDOM! %% 94
    for %%j in (!idx!) do set "str=!str!!chars:~%%j,1!"
)


set "%~1=!str!"
set "%~2=%r_len%"
exit /b
