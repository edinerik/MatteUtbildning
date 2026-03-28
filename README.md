# MatteLäraren

En native iOS-app för barn som lär sig grundläggande matematik genom att öva på att ställa upp tal.

## Om appen

MatteLäraren lär barn att räkna med uppställning — samma metod som används på papper i skolan. Barnet ser talen uppställda kolumn för kolumn och fyller i svaret siffra för siffra, med stöd för minnessiffra.

## Räknesätt

### Addition
Tvåsiffriga tal med eller utan minnessiffra.

```
    [1]        ← minnessiffra (orange, visas vid behov)
 [2][7]
+[3][5]
-------
 [6][2]        ← barnet fyller i: ental → minnessiffra → tiotal
```

- Hälften av uppgifterna kräver minnessiffra
- Minnessiffran är alltid 1

### Multiplikation
Tvåsiffrigt tal gånger ensiffrigt tal, med eller utan minnessiffra.

```
    [3]        ← minnessiffra (kan vara 1–8)
 [2][7]
×   [5]
---------
[1][3][5]      ← barnet fyller i: ental → minnessiffra → tiotal → hundratal
```

- Svaret kan vara 2 eller 3 siffror
- Minnessiffran valideras mot rätt värde (inte alltid 1)

## Pedagogisk design

- Barnet matar in svaret **kolumn för kolumn**, från höger till vänster (ental först)
- Vid minnessiffra visas en **liten orange ruta** ovanför tiotalskolumnen i det övre talet — barnet skriver dit minnessiffran innan det fortsätter
- **Fel svar** ger en skakanimation och cellen töms — barnet försöker igen
- **Rätt svar** firas med en "Rätt!"-overlay och konfetti

## Tekniskt

- **Språk:** Swift 6
- **UI:** SwiftUI
- **Krav:** iOS 17+
- **Beroenden:** inga externa
- **State:** `@Observable` + `@MainActor`
- **Byggverktyg:** [xcodegen](https://github.com/yonaskolb/XcodeGen)

## Filstruktur

```
MatteUtbildning/
├── project.yml
└── MatteUtbildning/
    ├── App/
    │   └── MatteUtbildningApp.swift
    ├── Models/
    │   ├── AdditionProblem.swift
    │   └── MultiplicationProblem.swift
    ├── Views/
    │   ├── HomeView.swift
    │   ├── AdditionView.swift
    │   └── MultiplicationView.swift
    └── Components/
        ├── VerticalAdditionView.swift
        ├── VerticalMultiplicationView.swift
        ├── NumberCell.swift          ← sifferruta + CarryCell
        └── NumberPad.swift           ← eget tangentbord (0–9)
```

## Bygga och köra

```bash
xcodegen generate
open MatteUtbildning.xcodeproj
```

Välj en iOS-simulator i Xcode och tryck **⌘R**.
