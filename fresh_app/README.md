# ALAA DESIGNER — Fresh Flutter App

This is a clean Flutter application draft in its own folder and branch. It is not the previous WebView application.

## Current foundation
- Native Flutter Android app (not WebView)
- Arabic RTL interface
- Brand palette: #1976D2, #29B6F6, #0A2855, #4FC3F7
- Initial home screen and navigation for services, packages, offers, portfolio, and account

## Android build
A GitHub Actions workflow builds and analyzes the Android app whenever this folder changes on the `fresh-start-alaa-designer` branch. The generated APK is uploaded as a workflow artifact after a successful build.

## Next implementation stages
1. Add the supplied official ALAA DESIGNER logo as app artwork and launcher icon.
2. Complete the service, package, offer, portfolio, account, and request screens.
3. Connect Supabase database and image storage.
4. Build and test a signed release package.

The current code is an early development draft; it is not yet a finished production app.
