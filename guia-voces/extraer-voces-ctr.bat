@echo off
rem Voces CTR en castellano desde tu disco EUR/PAL.
rem Doble clic, o arrastra tu .bin EUR encima de este .bat.
rem No pide administrador; Bypass solo vale para este proceso.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0extraer-voces-ctr.ps1" %*
