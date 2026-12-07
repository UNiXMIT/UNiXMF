@ECHO OFF
SET "MYDIR=%CD%"
FOR %%V IN ("Rocket Software" "Micro Focus") DO FOR %%P IN ("Enterprise Developer" "Enterprise Server" "Visual COBOL" "COBOL Server") DO CALL :SETUP "%%~V" "%%~P" "%~1"
GOTO :END

:SETUP
IF NOT EXIST "C:\Program Files (x86)\%~1\%~2\" GOTO :END
SET "COBDIR=C:\Program Files (x86)\%~1\%~2"
SET "MFTRACE_ANNOTATIONS=%COBDIR%\etc\mftrace\annotations"
SET "PATH=%COBDIR%\src\enterpriseserver\xa;%PATH%"
IF "%~3"=="64" GOTO :SETUP64
CALL "%COBDIR%\createenv.bat"
:: SET "PATH=%COBDIR%\bin;%COBDIR%\binn;%PATH%"
:: SET "LIB=%COBDIR%\lib\;%LIB%"
GOTO :END

:SETUP64
CALL "%COBDIR%\createenv.bat" 64
:: SET "PATH=%COBDIR%\bin64;%COBDIR%\binn64;%COBDIR%\bin;%COBDIR%\binn;%PATH%"
:: SET "LIB=%COBDIR%\lib64\;%LIB%"
GOTO :END

:END
CD /D "%MYDIR%"