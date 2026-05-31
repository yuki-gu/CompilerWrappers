@echo off
set dirname="コンパイル用フォルダ"
set dirpath=%~dp0\%dirname%
set current=%CD%
if not exist "%dirpath%" (
    md "%dirpath%"
)
title 実行
if "%~1" == "" (
    echo ファイルを指定してください。
    goto :End
    exit /B
)
if "%~2" == "" (
    if exist "%~1" (
        call :Execution "%~1" 1
    ) else (
        echo パスが間違っています。
    )
) else (
    if exist "%~2" (
        if "%~1" == "0" (
            call :Execution "%~2" 0
        ) else (
            call :Execution "%~2" 1
        )
    ) else (
        echo パスが間違っています。
    )
)
goto :End

:Execution
copy /Y "%~1" "%dirpath%\%~nx1" > nul
cd /D "%dirpath%"
gcc -o "%~n1" "%~nx1"
del /q "%~nx1"
if not %errorlevel% == 0 (
    echo;
    echo ビルドエラー発生
    exit /B
)
if "%2" == "0" (
    call :mv "%~1"
    exit /B
)
echo 実行結果
"%~n1.exe"
for %%f in (*.exe) do (
    del /q "%%f"
)
exit /B

:mv
cd /D "%current%"
move /Y "%dirpath%\*.exe" "%~dp1" > nul
exit /B

:End
cd %current%
echo;
echo 終了
pause > nul
exit /B