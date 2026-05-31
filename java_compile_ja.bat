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
        call :Execution "%~1" a
    ) else (
        echo パスが間違っています。
    )
) else (
    if exist "%~2" (
        if "%~1" == "0" (
            call :Execution "%~2" 0
        ) else if "%~1" == "1" (
            call :Execution "%~2" 1
        ) else (
            call :Execution "%~2" a
        )
    ) else (
        echo パスが間違っています。
    )
)
goto :End

:Execution
copy /Y "%~1" "%dirpath%\%~nx1" > nul
cd /D "%dirpath%"
javac -encoding UTF-8 "%~nx1"
del /q "%~nx1"
if not %errorlevel% == 0 (
    echo;
    echo ビルドエラー発生
    exit /B
)
if "%2" == "0" (
    call :mv "%~1" "*.class"
    exit /B
)
if "%2" == "1" (
    call :mk "%~n1"
    jar -cvfm "%~n1.jar" manifest.mf *.class > nul
    del manifest.mf
    for %%f in (*.class) do (
        del /q "%%f"
    )
    call :mv "%~1" "%~n1.jar"
    exit /B
)
echo 実行結果
java "%~n1"
if not %errorlevel% == 0 (
    echo;
    echo コンパイルエラー発生
)
for %%f in (*.class) do (
    del /q "%%f"
)
exit /B

:mv
cd /D "%current%"
move /Y "%dirpath%\%~2" "%~dp1" > nul
exit /B

:mk
echo Main-Class: %~1> manifest.mf
exit /B

:End
cd /D "%current%"
echo;
echo 終了
pause > nul
exit /B