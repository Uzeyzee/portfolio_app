# My Portfolio App

This is my Flutter app! It's a simple portfolio app where I can show my skills and let people contact me.

## What does it do?

- Shows my profile picture and about me
- Lists my skills
- Has a contact form
- Can switch between light and dark mode

## Screenshots

### Light Mode
![img_1.png](img_1.png)

### Dark Mode
![img.png](img.png)

## What I used to build this

- Flutter (for making the app)
- Dart (the programming language)
- GetX (helps with the dark/light mode switch)

## How the files are organized

portfolio_app/
├── lib/
│   ├── main.dart (where the app starts)
│   ├── controllers/
│   │   └── theme_controller.dart (controls light/dark mode)
│   ├── screens/
│   │   └── portfolio_screen.dart (main screen)
│   └── components/
│       ├── custom_text_field.dart (text boxes)
│       ├── social_button.dart (social media buttons)
│       └── skill_chip.dart (skill badges)
├── assets/images/ (my pictures go here)
└── pubspec.yaml (list of packages I'm using)

## How to run this app

1. Make sure you have Flutter installed
2. Open the project in Android Studio
3. Run flutter pub get in the terminal
4. Click the green play button to run

## How to build the APK file

flutter build apk --release

The APK file will be in: build/app/outputs/flutter-apk/app-release.apk

## Problems I faced

- Had to learn how GetX works for the theme switching
- Figuring out the folder structure took some time
- Learning how to use custom widgets

## What I learned

- How to build a Flutter app from scratch
- Using GetX for state management
- Making reusable components
- Building an APK file

## Future improvements

- Add more pages
- Connect the contact form to email
- Add animations
- Make the social buttons actually open links

## Applicaton Test 
https://appetize.io/app/b_pvwkvbnycb6nur67j5nox7mspy Test on appetize.io

## Author

Favour Uzezi Okpako
- GitHub: uzeyzee
- Email: okpakofavouruzezi9@gmail.com


---

This is my HNG13 Mobile Track task submission. Stage 0.
