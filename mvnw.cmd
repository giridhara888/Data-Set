@echo off
set "MAVEN_HOME=%USERPROFILE%\maven\apache-maven-3.9.9"
if exist "%MAVEN_HOME%\bin\mvn.cmd" (
    "%MAVEN_HOME%\bin\mvn.cmd" -f backend\pom.xml %*
) else (
    mvn -f backend\pom.xml %*
)
