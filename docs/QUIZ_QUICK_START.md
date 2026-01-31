# AI Quiz Generation - Quick Start Guide

## 🚀 Getting Started

### 1. Configure API Key
```bash
# Set environment variable
export GEMINI_API_KEY="your-google-generative-ai-key"

# Or in pubspec.yaml for local testing
flutter run --dart-define=GEMINI_API_KEY="your-key"
```

### 2. Initialize Dependencies
```dart
// main.dart
await initializeDependencies(firebaseEnabled: true);
```

### 3. Generate Quiz
```dart
// In any page where you have context
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => QuizGenerationPage(
      lessonId: 'lesson_123',
      lessonTitle: 'Introduction to Photosynthesis',
      lessonContent: 'Complete lesson text here...',
      userId: 'current_user_id',
    ),
  ),
);
```

---

## 📊 Quiz Workflow

```
User selects lesson
        ↓
Navigate to QuizGenerationPage
        ↓
Select: # of questions (1-20)
Select: Difficulty (Easy/Medium/Hard)
        ↓
QuizGenerationPage triggers GenerateQuizEvent
        ↓
QuizBloc calls repository.generateQuiz()
        ↓
Repository calls AI Service
        ↓
AI Service (Gemini):
  - Uses strict lesson-only prompt
  - Generates MCQs with 4 options
  - Validates JSON output
        ↓
Questions saved to Firestore
        ↓
Navigate to QuizAttemptPage
        ↓
[SINGLE-SESSION ENFORCEMENT BEGINS]
  - Screen stays ON (WakeLock)
  - Back button DISABLED
  - Monitor app pause/resume
        ↓
User answers questions
        ↓
User clicks SUBMIT
        ↓
Score calculated
Results displayed
        ↓
User clicks CONTINUE
        ↓
Exit quiz, back to lesson
```

---

## 🎯 Key Features

### ✅ Lesson-Only Generation
```
System Prompt Constraint:
"Generate questions EXCLUSIVELY from the provided lesson content.
Do NOT use external knowledge or information not in the lesson."
```

### ✅ Single-Session Enforcement
- **Screen Always On**: Uses WakeLock to prevent sleep
- **No Back Button**: PopScope prevents navigation
- **Detects App Pause**: AppLifecycleState listener
- **Auto-Interrupt**: If user backgrounds app

### ✅ Flexible Difficulty Levels
- **Easy**: Direct recall (30 sec per question)
- **Medium**: Application (45 sec per question)
- **Hard**: Analysis/synthesis (60 sec per question)

---

## 🔧 State Management Events

### Generation Flow
```dart
GenerateQuizEvent(
  lessonId: 'L123',
  lessonTitle: 'Photosynthesis',
  lessonContent: 'Full text...',
  numQuestions: 5,
  difficulty: 'medium',
)
```

### Attempt Flow
```dart
// Start
StartQuizAttemptEvent(quizId, userId)

// Answer question
AnswerQuestionEvent(questionIndex: 0, selectedIndex: 2)

// Navigate
PreviousQuestionEvent()
NextQuestionEvent()
GoToQuestionEvent(questionIndex)

// Submit
SubmitQuizAttemptEvent(quizId, userId, timeSpent)

// Handle app lifecycle
AppPauseEvent()
AppResumeEvent()
```

---

## 📱 UI Components

### QuizGenerationPage
```
┌─────────────────────────────────┐
│  Generate Quiz                  │
├─────────────────────────────────┤
│ Lesson: Photosynthesis          │
│ Content: 2500 characters        │
│                                 │
│ Number of Questions: [●●●●●] 5 │
│                                 │
│ Difficulty:                     │
│  [Easy] [●Medium●] [Hard]      │
│                                 │
│ ⚠️ Questions generated from     │
│    lesson content only.         │
│                                 │
│ [Generate Quiz]                 │
└─────────────────────────────────┘
```

### QuizAttemptPage (with enforced single-session)
```
┌──────────────────────────────┐
│◄ Quiz: Photosynthesis   [70%]│
├──────────────────────────────┤
│ Q1/5    [Difficulty: Medium] │
│                              │
│ What is photosynthesis?      │
│                              │
│ ◯ Energy conversion process  │
│ ◯ Decomposition reaction     │
│ ◉ Light to chemical energy  │
│ ◯ Cellular respiration       │
│                              │
│ [Previous]    [Next →]       │
└──────────────────────────────┘

[Screen stays on, back disabled, app pause detected]
```

### Results Dialog
```
┌────────────────────────────┐
│        ✓ Passed!           │
│   Score: 18/20 (90%)       │
│                            │
│ Correct: 18  Wrong: 2      │
│ Time: 8m 32s               │
│ Passing: 70%               │
│                            │
│     [Continue]             │
└────────────────────────────┘
```

---

## 🗄️ Firebase Collections

### Quiz Document
```json
{
  "quizId": {
    "lessonId": "L123",
    "title": "Quiz: Photosynthesis",
    "questions": [
      {
        "id": "Q1",
        "question": "What is the main...",
        "choices": ["A", "B", "C", "D"],
        "correctIndex": 2,
        "explanation": "Because...",
        "difficulty": "medium"
      }
    ],
    "status": "published",
    "createdByAI": true,
    "createdAt": timestamp,
    "updatedAt": timestamp
  }
}
```

### Attempt Document
```json
{
  "attemptId": {
    "quizId": "Q123",
    "userId": "U456",
    "lessonId": "L789",
    "answers": [
      {
        "questionId": "Q1",
        "selectedIndex": 2,
        "correctIndex": 2,
        "isCorrect": true,
        "timeSpent": 45
      }
    ],
    "score": 18,
    "totalQuestions": 20,
    "timeSpent": 512,
    "completedAt": timestamp
  }
}
```

---

## ⚠️ Single-Session Enforcement Details

### What Triggers Interruption
```
✗ User presses HOME button
✗ User opens another app
✗ Lock screen appears
✗ App backgrounded for any reason
✗ Device receives call

All → Interrupt attempt immediately
```

### What Does NOT Interrupt
```
✓ Notification banner (foreground)
✓ Permission dialogs
✓ App-internal navigation
✓ Keyboard appearance
```

### Recovery
```
User backgrounded quiz
        ↓
Alert: "Quiz Interrupted"
"You cannot resume this attempt."
        ↓
User clicks: Exit Quiz
        ↓
Back to lesson page
        ↓
Must start NEW quiz if desired
```

---

## 🧪 Testing Quiz Generation

### Test Case 1: Simple Quiz
```dart
// Input
lessonContent: "Photosynthesis converts light energy to chemical energy."
numQuestions: 2
difficulty: "easy"

// Expected
- 2 questions generated
- All about photosynthesis
- No external knowledge
- Easy difficulty (simple questions)
```

### Test Case 2: Insufficient Content
```dart
// Input
lessonContent: ""  // Empty
numQuestions: 5
difficulty: "medium"

// Expected
- Error: "Insufficient lesson content"
- Returns generationError
- No questions created
```

### Test Case 3: App Pause During Quiz
```dart
// State
- Quiz started
- User on question 3
- Answered 2 questions

// Action
- User presses HOME

// Expected
- AppPauseEvent triggered
- Alert shown: "Quiz Interrupted"
- User clicks EXIT
- Quiz page pops
- Attempt marked interrupted (not saved)
```

---

## 🔐 Security Notes

### API Key Safety
```dart
// ✗ Never hardcode in source
const apiKey = "sk-...";

// ✓ Use environment variable
String apiKey = const String.fromEnvironment('GEMINI_API_KEY');

// ✓ Or secure storage
final apiKey = await _secureStorage.read(key: 'gemini_api_key');
```

### Firestore Rules (Recommended)
```
// Only quiz creator/owner can modify
allow create: if request.auth.uid == request.resource.data.createdBy;
allow update: if request.auth.uid == resource.data.createdBy;
allow read: if resource.data.status == 'published';

// Only attempt owner can submit attempts
allow create: if request.auth.uid == request.resource.data.userId;
allow read: if request.auth.uid == resource.data.userId;
```

---

## 📊 Progress Metrics

The system tracks:
- Attempts per user
- Average score per quiz
- Completion rate
- Time per question
- Pass rate (70%+ threshold)

Access via:
```dart
context.read<QuizBloc>().add(GetQuizStatisticsEvent(quizId));
```

---

## 🐛 Common Issues

### Issue: "Insufficient lesson content"
**Cause:** Lesson content is too short or empty
**Solution:** Provide detailed lesson content with concepts to quiz on

### Issue: "Quiz Interrupted" immediately
**Cause:** WidgetsBindingObserver called too early
**Solution:** Ensure initState properly registers observer

### Issue: Score calculation wrong
**Cause:** Correct answers list not aligned
**Solution:** Verify correctIndex matches choices array index

### Issue: Gemini API key not found
**Cause:** Environment variable not set
**Solution:** Set GEMINI_API_KEY before running app

---

## 📚 Architecture Diagram

```
┌─────────────────────────────────────────────┐
│         Presentation (UI)                   │
│  QuizGenerationPage / QuizAttemptPage      │
│  + Widgets: QuestionCard, Timer, Results   │
└────────────┬────────────────────────────────┘
             │
┌────────────▼────────────────────────────────┐
│         BLoC (State Management)             │
│  QuizBloc + Events + States                │
└────────────┬────────────────────────────────┘
             │
┌────────────▼────────────────────────────────┐
│         Use Cases (Domain)                  │
│  GenerateQuiz, SubmitAttempt, etc.        │
└────────────┬────────────────────────────────┘
             │
┌────────────▼────────────────────────────────┐
│       Repository (Data Access)              │
│  QuizRepository Abstract + Implementation  │
└────────────┬────────────────────────────────┘
             │
      ┌──────┴──────┐
      │             │
┌─────▼──┐   ┌─────▼──────────────┐
│ Gemini │   │ Firestore          │
│  API   │   │ (Quizzes/Attempts) │
└────────┘   └────────────────────┘
```

---

## 🎓 Best Practices

1. **Before Quiz Generation**
   - Ensure lesson content is comprehensive
   - Test with different difficulty levels
   - Verify questions match lesson material

2. **During Quiz Attempt**
   - Encourage completion without backgrounding
   - Clear navigation about time limits
   - Progress visible throughout

3. **After Completion**
   - Show immediate results
   - Offer review of answers (future feature)
   - Allow re-attempt for different difficulty

4. **General**
   - Validate all inputs
   - Handle network errors gracefully
   - Cache results for offline access (future)

---

## 📞 Support Resources

- **Gemini API Docs**: https://ai.google.dev/docs
- **Firebase Docs**: https://firebase.flutter.dev
- **BLoC Pattern**: https://bloclibrary.dev
- **Clean Architecture**: https://resocoder.com

---

Generated: 2025
Last Updated: Implementation Complete
