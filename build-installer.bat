@echo off
chcp 65001 > nul
echo =============================================
echo   도서관 책벌레 - 설치 파일 빌드
echo =============================================
echo.

echo [1/3] JAR 파일 빌드 중...
cmd /c gradlew.bat bootJar --no-daemon
if %errorlevel% neq 0 (
    echo 빌드 실패. 오류를 확인하세요.
    pause
    exit /b 1
)
echo JAR 빌드 완료.
echo.

echo [2/3] 경량 JRE 생성 중...
if exist build\custom-jre rmdir /s /q build\custom-jre
jlink --add-modules java.base,java.compiler,java.desktop,java.instrument,java.management,java.naming,java.net.http,java.prefs,java.rmi,java.scripting,java.security.jgss,java.sql,java.xml.crypto,jdk.jfr,jdk.unsupported,jdk.crypto.ec,jdk.zipfs,jdk.naming.dns --output build/custom-jre --strip-debug --no-header-files --no-man-pages --compress=zip-6
if %errorlevel% neq 0 (
    echo JRE 생성 실패.
    pause
    exit /b 1
)
echo 경량 JRE 생성 완료.
echo.

echo [3/3] 설치 파일 생성 중...
for /f %%i in ('dir /b build\libs\*.jar 2^>nul') do set JAR_FILE=%%i
if not defined JAR_FILE (
    echo JAR 파일을 찾을 수 없습니다.
    pause
    exit /b 1
)
echo 발견된 JAR: %JAR_FILE%

if exist build\installer rmdir /s /q build\installer

jpackage --type app-image --name "LibraryBookworm" --app-version "1.0.0" --input build/libs --main-jar %JAR_FILE% --dest build/installer --runtime-image build/custom-jre --java-options "-Djava.awt.headless=false -Dfile.encoding=UTF-8 -Dspring.output.ansi.enabled=NEVER"

if %errorlevel% neq 0 (
    echo 설치 파일 생성 실패.
    echo jpackage가 PATH에 없으면 Java 21 JDK 설치 여부를 확인하세요.
    pause
    exit /b 1
)

copy 사용_설명서.txt build\installer\LibraryBookworm\사용_설명서.txt > nul

echo.
echo =============================================
echo   완료! build\installer\LibraryBookworm 폴더를
echo   zip으로 압축해서 배포하세요.
echo.
echo   배포 폴더 내용:
echo     LibraryBookworm.exe  <- 실행 파일
echo     사용_설명서.txt       <- 사용자 안내문
echo =============================================
pause
