# Deployment Guide

This guide outlines the procedures for deploying the Minicapping application using Expo EAS (Expo Application Services).

## Overview

Our deployment strategy uses the `main` branch as the source of truth for all production builds. This branch contains fully tested, deployable code. We utilize Expo EAS for both automated CI/CD builds and local development builds.

## Automated Deployment

The Scrum team has implemented GitHub workflows to automatically trigger builds whenever a PR is merged to the `main` branch.

![EAS Build Workflow](image/Deployment-Guide/1741475958378.png)

### Accessing Builds

All builds can be found on our shared EAS organization. For security reasons, direct links are not provided here - please refer to our internal Discord for access credentials.

## Local Deployment

### Prerequisites

- Node.js (LTS version recommended)
- npm or yarn
- Android Studio (for Android emulator)
- Physical Android device (optional)

### Essential Commands

```bash
# Install required CLI tools
npm install -g expo-cli eas-cli

# Log in to Expo
eas login

# Pull environment variables
eas env:pull

# Build for testing (generates APK)
eas build --profile production-apk --platform android

# Build for Play Store submission (generates AAB)
eas build --profile production-aab --platform android

# Check project health
npx expo-doctor

# Verify dependencies
npx expo install --check
```

### Key Configuration Files

- `app.config.js` - Contains Expo configuration
- `eas.json` - Defines EAS build profiles

### Deploying to a Device/Emulator

#### Using an Android Emulator:

1. Open Android Studio
2. Start an Android emulator
3. Drag & drop the APK file into the emulator window
4. The app icon should appear in the app drawer
5. Launch the app

#### Using a Physical Android Device:

1. Download the APK file: [Example APK](https://expo.dev/artifacts/eas/8WEZKRbuBgo9Lf28Mp7AGp.apk)
2. Transfer the APK to your device
3. Enable "Install from unknown sources" in device settings
4. Navigate to the APK on your device and tap to install
5. Launch the app from your app drawer

### Development Testing

To run the code locally in development mode:

```bash
# Install dependencies
npm i

# Generate native code
npx expo prebuild

# Run on Android
npx expo run:android
```

## Troubleshooting

For issues with deployment:

1. Check the EAS build logs in the Expo dashboard
2. Verify your environment variables are correctly configured
3. Make sure all dependencies are properly installed
4. For persistent issues, refer to the #deployment-help channel in our Discord

## Demo

For a demonstration of the deployed application in action, see our screen recording:

[Demo Video](https://github.com/user-attachments/assets/8383c1a8-a61a-46cb-aac4-659f15ddbd24)
