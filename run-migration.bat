@echo off
echo Running Database Migration...
echo.

echo Setting environment variables...
set DB_HOST=34.172.164.239
set DB_USER=codegen_user
set "DB_PASSWORD=JHIUGuygfy&^$^*56357"
set DB_NAME=codegen
set DB_PORT=3306

echo.
echo Environment variables set:
echo DB_HOST=%DB_HOST%
echo DB_USER=%DB_USER%
echo DB_NAME=%DB_NAME%
echo DB_PORT=%DB_PORT%
echo.

echo Running migration script...
npm run migrate-db

echo.
echo Migration completed!
pause 