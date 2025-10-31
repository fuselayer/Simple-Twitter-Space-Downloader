@echo off
title FFmpeg M3U8 to MP3 Transcoder

REM -- Set the download directory --
set "download_folder=C:\Users\Name\folder"

REM -- Prompt user for the stream link --
echo.
echo Please paste the stream link (M3U8 or other) and press Enter.
set /p stream_link="Stream URL: "

REM -- Prompt user for the output file name --
echo.
echo Please enter the desired name for the output file (without extension).
set /p output_name="Output File Name: "

REM -- Get the current date and format it as mm-dd-yyyy --
set "month=%date:~4,2%"
set "day=%date:~7,2%"
set "year=%date:~10,4%"
set "formatted_date=%month%-%day%-%year%"

REM -- Construct the full output file path --
set "full_output_path=%download_folder%\%output_name%-%formatted_date%.mp3"

REM -- Display the command that will be run --
echo.
echo =================================================================
echo The file will be saved as:
echo %full_output_path%
echo.
echo Starting FFmpeg...
echo =================================================================
echo.

REM -- Run the FFmpeg command --
ffmpeg -i "%stream_link%" "%full_output_path%"

REM -- Keep the window open to see the result --
echo.
echo =================================================================
echo. 
echo Transcoding finished. Press any key to close this window.
echo.
pause >nul
