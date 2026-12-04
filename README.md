<div align="center">

<img src="assets/rin_still.png" alt="Rin, the LIVI mascot" width="150">

# LIVI

### Learn a language by *talking*.

Text an AI friend in Madrid, Paris, Tokyo or Seoul.<br>
Tap any word to see what it means, keep it, and come back to review it.

**[speaklivi.com](https://speaklivi.com)** · **[Try the live web app](https://app.speaklivi.com)** · Ages 16+

<a href="https://speaklivi.com"><img src="docs/live/website.png" alt="The speaklivi.com home page" width="820"></a>

</div>

---

## See LIVI

Screens from the live product: [app.speaklivi.com](https://app.speaklivi.com) and [speaklivi.com](https://speaklivi.com).

<div align="center">

<img src="docs/live/app-welcome.png" alt="Welcome screen" width="240">&nbsp;
<img src="docs/live/app-cities.png" alt="Friends in every city" width="240">&nbsp;
<img src="docs/live/app-home.png" alt="Home screen" width="240">

<img src="docs/live/app-tap-word.png" alt="Tapping a word in a chat" width="240">&nbsp;
<img src="docs/live/app-learn.png" alt="Key phrase and grammar tip from a chat" width="240">&nbsp;
<img src="docs/live/app-progress.png" alt="Language progress screen" width="240">

<img src="docs/live/website-friends.png" alt="Postcards from the four friends on speaklivi.com" width="240">

</div>

## Why LIVI

Most language apps teach you to finish lessons. Real language happens in small talk: someone tells you about their day, you only half understand, and you answer anyway.

LIVI is built around that moment. Write back with mistakes and all. Your friend gets what you meant and keeps the conversation going.

## The loop

| Step | What happens |
|---|---|
| **1. Text a friend** | Each friend has a city, a personality and a language. |
| **2. Tap any word** | The meaning appears right there, without leaving the chat. |
| **3. Keep it** | Saved words land in your notebook. |
| **4. Come back** | Review them in a minute. |

## Meet the friends

| Friend | City | Language |
|---|---|---|
| Mateo | Madrid | Spanish |
| Camille | Paris | French |
| Haru | Tokyo | Japanese |
| Yeon | Seoul | Korean |

All of them are AI characters, labelled as AI. They are good for practice, not a replacement for a teacher, and they can make mistakes.

## About this repository

This is the **showcase edition**: a small, separate Flutter app with three screens that show how LIVI feels.

- **Friends**: pick who you want to talk to.
- **Chat**: a sample chat with Mateo, with tappable words and a "Learn this" card.
- **Words**: flip through what you saved.

<div align="center">
<img src="docs/friends.png" alt="Showcase: friends" width="220">&nbsp;
<img src="docs/chat.png" alt="Showcase: tapping a word" width="220">&nbsp;
<img src="docs/words.png" alt="Showcase: saved words" width="220">
</div>

Everything here runs on **scripted sample data**. There is no server, account or AI model in this repository. The production app and its source code are private; try the real thing at [app.speaklivi.com](https://app.speaklivi.com).

## Run it

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install).

```bash
git clone https://github.com/Vitaintelligence/speak-livi.git
cd speak-livi
flutter pub get
flutter run -d chrome
```

Run the walkthrough test (pick a friend, save a word, review it):

```bash
flutter test
```

## Layout

```
lib/
  main.dart                 app shell and navigation
  theme.dart                the warm "paper" look
  data.dart                 scripted friends and words
  screens/                  friends, chat, words
assets/                     friend portraits, Rin, font
```

## License

**All rights reserved.** You may look at this project and run it to evaluate it. You may not copy, reuse, redistribute or submit any of it as your own. See [LICENSE](LICENSE).
