# 📦 App Onboarding Engine
A powerful, dynamic Flutter onboarding engine with widget highlights, custom overlays, and step-by-step guidance.   
Create beautiful in-app onboarding, feature tours, and UI walkthroughs by highlighting any widget using `GlobalKey` — fully dynamic and reusable.

---

## ✨ Features
✅ Dynamic onboarding steps   
✅ Highlight any widget using GlobalKey   
✅ Custom dim overlay with transparent hole   
✅ Tooltip with title, description, and next/finish actions   
✅ Clean architecture (library-ready structure)   
✅ Very easy integration (single method call)   
✅ Perfect for app tours, feature discovery, and first-time user guidance   

---

## 📸 Preview
![app onboarding](https://github.com/user-attachments/assets/bb6e0763-c27d-4be7-9c3f-9316a401e0c5)



---

## 📦 Installation
### Add this to your `pubspec.yaml`:
```yaml
dependencies:
  flutter_app_onboarding_engine:
    path: '.../flutter_app_onboarding_engine/flutter_app_onboarding_engine'
```

##

### From GitHub
```yaml
dependencies:
  flutter_app_onboarding_engine:
    git:
      url: https://github.com/yourusername/flutter_app_onboarding_engine.git
```

---

## 🧠 Basic Usage
### Step 1 — Create GlobalKeys
```dart
final GlobalKey buttonKey = GlobalKey();
final GlobalKey cardKey = GlobalKey();
```

##

### Step 2 — Assign keys to widgets
```dart
ElevatedButton(
  key: buttonKey,
  onPressed: () {},
  child: const Text("My Button"),
);

Card(
  key: cardKey,
  child: const Padding(
    padding: EdgeInsets.all(20),
    child: Text("Important Card"),
  ),
);
```

##

### Step 3 — Start Onboarding
```dart
OnboardingEngine.start(
  context,
  steps: [
    OnboardingStep(
      targetKey: buttonKey,
      title: "This is Button",
      description: "Click here to perform action",
    ),
    OnboardingStep(
      targetKey: cardKey,
      title: "This is Card",
      description: "Important information shown here",
    ),
  ],
);
```

---

## 🧩 How It Works
- You provide GlobalKey of widgets you want to highlight.

- Engine calculates widget position.

- Custom overlay is drawn with a hole around the widget.

- Tooltip appears explaining the feature.

- User navigates through steps.

---

## 📁 Library Structure
```text
lib/
 ├── flutter_app_onboarding_engine.dart
 └── src/
     ├── controller/
     ├── model/
     ├── overlay/
     ├── painter/
     ├── widgets/
     └── onboarding_engine.dart
```

---

## 📄 License
```text
Copyright (c) 2026 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy  
of this software and associated documentation files (the "Software"), to deal  
in the Software without restriction, including without limitation the rights  
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell  
copies of the Software, and to permit persons to whom the Software is  
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all  
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED **"AS IS"**, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR  
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,  
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
```
