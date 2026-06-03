@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Setup Aula CG - FreeGLUT local - V4 corrigido

echo ============================================================
echo  SETUP AULA CG - DEV-C++ + FREEGLUT LOCAL - V4 CORRIGIDO
echo ============================================================
echo.
echo Este script:
echo 1. Usa primeiro a FreeGLUT local em vendor\freeglut-mingw;
echo 2. Copia a biblioteca para Documentos\AULA_CG\freeglut;
echo 3. Cria Documentos\AULA_CG\ProjetoOpenGL;
echo 4. Usa o main.cpp da pasta do script, se existir;
echo 5. Cria configuracoes do Dev-C++ e BATs de compilacao estatica.
echo.
echo Nao precisa de usuario administrador.
echo Nao copia arquivos para C:\Windows\System32.
echo Nao precisa copiar freeglut.dll, pois usa linkagem estatica.
echo.

REM Pasta onde este script esta localizado.
set "SCRIPT_DIR=%~dp0"
set "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"

REM Link do ZIP do repositorio publicado no GitHub.
set "REPO_ZIP_URL=https://github.com/rafaelcmorais/opengl-freeglut-devcpp/archive/refs/heads/main.zip"

REM Localizar pasta Documentos do usuario atual.
for /f "usebackq delims=" %%D in (`powershell -NoProfile -ExecutionPolicy Bypass -Command "[Environment]::GetFolderPath('MyDocuments')"`) do set "DOCS=%%D"

if not defined DOCS (
    echo ERRO: Nao foi possivel localizar a pasta Documentos.
    pause
    exit /b 1
)

set "BASE=%DOCS%\AULA_CG"
set "PROJ=%BASE%\ProjetoOpenGL"
set "DEST_FREEGLUT=%BASE%\freeglut"
set "ZIP=%BASE%\opengl-freeglut-devcpp.zip"
set "SRC=%BASE%\repo_baixado"
set "LOCAL_FREEGLUT=%SCRIPT_DIR%\vendor\freeglut-mingw"

echo Pasta do script:
echo %SCRIPT_DIR%
echo.
echo Pasta base:
echo %BASE%
echo.

mkdir "%BASE%" 2>nul
mkdir "%PROJ%" 2>nul

set "FREEGLUT_SOURCE="

if exist "%LOCAL_FREEGLUT%\include\GL\glut.h" (
    echo FreeGLUT local encontrada:
    echo %LOCAL_FREEGLUT%
    set "FREEGLUT_SOURCE=%LOCAL_FREEGLUT%"
) else (
    echo FreeGLUT local nao encontrada em:
    echo %LOCAL_FREEGLUT%
    echo.
    echo Baixando ZIP do repositorio configurado em REPO_ZIP_URL...

    if exist "%SRC%" rmdir /s /q "%SRC%"
    mkdir "%SRC%" 2>nul

    powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; $wc=New-Object System.Net.WebClient; $wc.DownloadFile('%REPO_ZIP_URL%', '%ZIP%')"

    if errorlevel 1 (
        echo.
        echo ERRO: Falha ao baixar o ZIP do repositorio.
        echo Edite a variavel REPO_ZIP_URL no script antes de usar fora da copia local.
        echo Link configurado:
        echo %REPO_ZIP_URL%
        pause
        exit /b 1
    )

    if not exist "%ZIP%" (
        echo ERRO: O arquivo ZIP nao foi encontrado apos o download.
        pause
        exit /b 1
    )

    echo Extraindo ZIP...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; Add-Type -AssemblyName System.IO.Compression.FileSystem; [System.IO.Compression.ZipFile]::ExtractToDirectory('%ZIP%', '%SRC%')"

    if errorlevel 1 (
        echo Metodo .NET falhou. Tentando extrair com tar...
        tar -xf "%ZIP%" -C "%SRC%"
    )

    for /f "usebackq delims=" %%F in (`powershell -NoProfile -ExecutionPolicy Bypass -Command "$base='%SRC%'; $f=Get-ChildItem -Path $base -Recurse -Filter glut.h -ErrorAction SilentlyContinue | Where-Object { $_.FullName -like '*\vendor\freeglut-mingw\include\GL\glut.h' } | Select-Object -First 1; if($f){ $gl=Split-Path $f.FullName -Parent; $inc=Split-Path $gl -Parent; $root=Split-Path $inc -Parent; Write-Output $root }"`) do set "FREEGLUT_SOURCE=%%F"
)

if not defined FREEGLUT_SOURCE (
    echo.
    echo ERRO: Nao foi possivel encontrar vendor\freeglut-mingw\include\GL\glut.h.
    echo Verifique se a biblioteca local esta presente no repositorio.
    pause
    exit /b 1
)

if not exist "%FREEGLUT_SOURCE%\Copying.txt" (
    echo AVISO: Copying.txt nao foi encontrado na FreeGLUT de origem.
)

if not exist "%FREEGLUT_SOURCE%\Readme.txt" (
    echo AVISO: Readme.txt nao foi encontrado na FreeGLUT de origem.
)

echo.
echo Copiando FreeGLUT para:
echo %DEST_FREEGLUT%
if exist "%DEST_FREEGLUT%" rmdir /s /q "%DEST_FREEGLUT%"
xcopy "%FREEGLUT_SOURCE%" "%DEST_FREEGLUT%\" /E /I /Y >nul

if errorlevel 1 (
    echo ERRO: Falha ao copiar a FreeGLUT para Documentos\AULA_CG.
    pause
    exit /b 1
)

set "FREEGLUT=%DEST_FREEGLUT%"
set "FREEGLUT_FWD=%FREEGLUT:\=/%"

echo.
echo FreeGLUT configurada em:
echo %FREEGLUT%
echo.

if exist "%SCRIPT_DIR%\main.cpp" (
    echo Copiando main.cpp local do repositorio para o projeto...
    copy /Y "%SCRIPT_DIR%\main.cpp" "%PROJ%\main.cpp" >nul
) else (
    echo main.cpp local nao encontrado. Criando exemplo padrao...
    (
    echo #include ^<GL\glut.h^>
    echo.
    echo void redesenha^(^) {
    echo     glClearColor^(1.0, 1.0, 1.0, 0.0^);
    echo     glClear^(GL_COLOR_BUFFER_BIT^);
    echo     glPointSize^(5.0^);
    echo     glColor3f^(1.0, 0.0, 0.0^);
    echo     glBegin^(GL_POINTS^);
    echo     glVertex2f^(0, 0^);
    echo     glEnd^(^);
    echo     glFlush^(^);
    echo }
    echo.
    echo int main^(int argc, char **argv^) {
    echo     glutInit^(^&argc, argv^);
    echo     glutInitDisplayMode^(GLUT_SINGLE ^| GLUT_RGB^);
    echo     glutInitWindowSize^(400, 400^);
    echo     glutInitWindowPosition^(0, 0^);
    echo     glutCreateWindow^("Projeto OpenGL"^);
    echo     gluOrtho2D^(-20, 20, -20, 20^);
    echo     glutDisplayFunc^(redesenha^);
    echo     glutMainLoop^(^);
    echo     return 0;
    echo }
    ) > "%PROJ%\main.cpp"
)

if errorlevel 1 (
    echo ERRO: Nao foi possivel criar ou copiar main.cpp.
    pause
    exit /b 1
)

echo Criando CONFIGURACOES_DEVCPP.txt...
(
echo CONFIGURACOES PARA DEV-C++ - FREEGLUT LOCAL ESTATICA
echo.
echo Caminho da FreeGLUT:
echo %FREEGLUT%
echo.
echo Abra o projeto no Dev-C++ e acesse:
echo Projeto ^> Opcoes do Projeto ^> Parametros
echo.
echo ============================================================
echo CAMPO: Compilador C++
echo ============================================================
echo -I"%FREEGLUT_FWD%/include" -DFREEGLUT_STATIC
echo.
echo ============================================================
echo CAMPO: Linker - 64 bits
echo ============================================================
echo -L"%FREEGLUT_FWD%/lib/x64" -lfreeglut_static -lglu32 -lopengl32 -lgdi32 -lwinmm
echo.
echo ============================================================
echo CAMPO: Linker - 32 bits
echo ============================================================
echo -L"%FREEGLUT_FWD%/lib" -lfreeglut_static -lglu32 -lopengl32 -lgdi32 -lwinmm
echo.
echo OBSERVACOES:
echo 1. Coloque cada configuracao em uma unica linha.
echo 2. Usando freeglut_static, nao precisa copiar freeglut.dll.
echo 3. Para Dev-C++ 64 bits, use lib/x64.
echo 4. Para Dev-C++ 32 bits, use lib.
) > "%PROJ%\CONFIGURACOES_DEVCPP.txt"

echo Criando compilar_x64_estatico.bat...
(
echo @echo off
echo setlocal EnableExtensions
echo title Compilar OpenGL x64 - FreeGLUT estatica
echo cd /d "%%~dp0"
echo set "FREEGLUT=%FREEGLUT%"
echo set "FREEGLUT_FWD=%FREEGLUT_FWD%"
echo set "GPP=g++"
echo if exist "C:\Program Files ^(x86^)\Dev-Cpp\MinGW64\bin\g++.exe" set "GPP=C:\Program Files ^(x86^)\Dev-Cpp\MinGW64\bin\g++.exe"
echo if exist "C:\Dev-Cpp-5.11\MinGW64\bin\g++.exe" set "GPP=C:\Dev-Cpp-5.11\MinGW64\bin\g++.exe"
echo if exist "C:\Dev-Cpp\MinGW64\bin\g++.exe" set "GPP=C:\Dev-Cpp\MinGW64\bin\g++.exe"
echo echo Usando compilador:
echo echo %%GPP%%
echo echo.
echo "%%GPP%%" main.cpp -o ProjetoOpenGL.exe -I"%%FREEGLUT_FWD%%/include" -DFREEGLUT_STATIC -L"%%FREEGLUT_FWD%%/lib/x64" -lfreeglut_static -lglu32 -lopengl32 -lgdi32 -lwinmm
echo if errorlevel 1 ^(
echo     echo.
echo     echo ERRO: falha na compilacao x64.
echo     echo Verifique se existe compilador 64 bits instalado.
echo     pause
echo     exit /b 1
echo ^)
echo echo.
echo echo Compilado com sucesso: ProjetoOpenGL.exe
echo pause
) > "%PROJ%\compilar_x64_estatico.bat"

echo Criando compilar_32_estatico.bat...
(
echo @echo off
echo setlocal EnableExtensions
echo title Compilar OpenGL 32 bits - FreeGLUT estatica
echo cd /d "%%~dp0"
echo set "FREEGLUT=%FREEGLUT%"
echo set "FREEGLUT_FWD=%FREEGLUT_FWD%"
echo set "GPP=g++"
echo if exist "C:\Dev-Cpp\bin\g++.exe" set "GPP=C:\Dev-Cpp\bin\g++.exe"
echo if exist "C:\Program Files ^(x86^)\Dev-Cpp\MinGW32\bin\g++.exe" set "GPP=C:\Program Files ^(x86^)\Dev-Cpp\MinGW32\bin\g++.exe"
echo echo Usando compilador:
echo echo %%GPP%%
echo echo.
echo "%%GPP%%" main.cpp -o ProjetoOpenGL.exe -I"%%FREEGLUT_FWD%%/include" -DFREEGLUT_STATIC -L"%%FREEGLUT_FWD%%/lib" -lfreeglut_static -lglu32 -lopengl32 -lgdi32 -lwinmm
echo if errorlevel 1 ^(
echo     echo.
echo     echo ERRO: falha na compilacao 32 bits.
echo     echo Verifique se o g++.exe do Dev-C++ 32 bits funciona.
echo     pause
echo     exit /b 1
echo ^)
echo echo.
echo echo Compilado com sucesso: ProjetoOpenGL.exe
echo pause
) > "%PROJ%\compilar_32_estatico.bat"

echo Criando ProjetoOpenGL.dev...
(
echo [Project]
echo FileName=ProjetoOpenGL.dev
echo Name=ProjetoOpenGL
echo UnitCount=1
echo Type=1
echo Ver=2
echo ObjFiles=
echo Includes=
echo Libs=
echo PrivateResource=
echo ResourceIncludes=
echo MakeIncludes=
echo Compiler=-DFREEGLUT_STATIC
echo CppCompiler=-I"%FREEGLUT_FWD%/include" -DFREEGLUT_STATIC
echo Linker=-L"%FREEGLUT_FWD%/lib/x64" -lfreeglut_static -lglu32 -lopengl32 -lgdi32 -lwinmm
echo IsCpp=1
echo Icon=
echo ExeOutput=
echo ObjectOutput=
echo LogOutput=
echo LogOutputEnabled=0
echo OverrideOutput=0
echo OverrideOutputName=
echo HostApplication=
echo UseCustomMakefile=0
echo CustomMakefile=
echo CommandLine=
echo Folders=
echo IncludeVersionInfo=0
echo SupportXPThemes=0
echo CompilerSet=0
echo CompilerSettings=0000000000000000000000000
echo.
echo [Unit1]
echo FileName=main.cpp
echo CompileCpp=1
echo Folder=
echo Compile=1
echo Link=1
echo Priority=1000
echo OverrideBuildCmd=0
echo BuildCmd=
) > "%PROJ%\ProjetoOpenGL.dev"

echo.
echo ============================================================
echo SETUP FINALIZADO COM SUCESSO
echo ============================================================
echo.
echo Pasta criada:
echo %PROJ%
echo.
echo Arquivos criados:
echo - ProjetoOpenGL.dev
echo - main.cpp
echo - CONFIGURACOES_DEVCPP.txt
echo - compilar_x64_estatico.bat
echo - compilar_32_estatico.bat
echo.
echo Proximo passo:
echo 1. Abra ProjetoOpenGL.dev no Dev-C++.
echo 2. Se nao compilar direto, copie as configuracoes do TXT.
echo 3. Como alternativa, execute compilar_x64_estatico.bat ou compilar_32_estatico.bat.
echo.
pause
start "" "%PROJ%"
endlocal
