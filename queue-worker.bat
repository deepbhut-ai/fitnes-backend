@echo off
title Fitness Backend - Workers
echo ============================================
echo   Fitness Backend - Starting Workers
echo ============================================
echo.

:: Start schedule:work in a new window
echo [1/3] Starting schedule:work...
start "Fitness Schedule Worker" /min cmd /k "cd /d D:\wamp64\www\fitness-backend && echo Starting fitness_schedule_worker... && php artisan schedule:work"

:: Start Pinggy SSH tunnel in a new window
echo [2/3] Starting Pinggy SSH tunnel...
start "Fitness Pinggy Tunnel" /min cmd /k "cd /d D:\wamp64\www\fitness-backend && echo Starting fitness_pinggy_tunnel... && for /L %%i in (1,0,1) do ssh -p 443 -R0:127.0.0.1:8028 -L127.0.0.1:4328:localhost:4300 -o StrictHostKeyChecking=no -o ServerAliveInterval=30 v386d8yxTSv+force@pro.pinggy.io & timeout /t 10"

:: Start queue:work in current window
echo [3/3] Starting queue:work...
:loop
php artisan queue:work --tries=3
echo Queue worker stopped, restarting in 5 seconds...
timeout /t 5
goto loop