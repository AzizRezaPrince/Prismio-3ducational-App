# 🚀 Getting Started - Backend Integration

## What Is This?

Your Flutter Prismio app is now connected to a Python FastAPI backend. All teacher operations (classrooms, lessons, quizzes, etc.) are now API-driven instead of using mock data.

## The Simplest Path Forward

### Step 1: Start the Backend (One-Time Setup)

```bash
# Navigate to backend directory
cd backend/teacher_backend

# Create virtual environment
python -m venv venv

# Activate it
venv\Scripts\activate    # Windows
# or
source venv/bin/activate  # Mac/Linux

# Install dependencies
pip install -r requirements.txt

# Start server
uvicorn main:app --reload --port 8000
```

✅ **Done!** Backend is running at `http://localhost:8000`

### Step 2: Verify Backend is Working

Open your browser and go to:
```
http://localhost:8000/docs
```

You should see API documentation with all available endpoints.

### Step 3: Use Backend in Your Code

Copy this pattern into any teacher screen:

```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MyTeacherScreen extends StatefulWidget {
  @override
  State<MyTeacherScreen> createState() => _MyTeacherScreenState();
}

class _MyTeacherScreenState extends State<MyTeacherScreen> {
  @override
  void initState() {
    super.initState();
    // Load data after widget is ready
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userId = FirebaseAuth.instance.currentUser?.uid ?? '';
      context.read<TeacherBloc>().add(
        GetTeacherDashboardRequested(teacherId: userId),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TeacherBloc, TeacherState>(
      builder: (context, state) {
        // Show loading
        if (state is TeacherLoading) {
          return const CircularProgressIndicator();
        }
        
        // Show data
        if (state is DashboardLoaded) {
          final data = state.dashboardData;
          return Text('Total classes: ${data["total_classrooms"]}');
        }
        
        // Show error
        if (state is TeacherError) {
          return Text('Error: ${state.message}');
        }
        
        return const Text('No data');
      },
    );
  }
}
```

**That's it!** You now have:
- ✅ Loading indicator
- ✅ Data display
- ✅ Error handling
- ✅ All API calls typed and safe

## Common Operations

### Get Classrooms
```dart
context.read<TeacherBloc>().add(
  GetTeacherClassroomsRequested(teacherId: userId),
);
// Receives: ClassroomsLoaded(classrooms: List)
```

### Create Classroom
```dart
context.read<TeacherBloc>().add(
  CreateClassroomRequested(
    teacherId: userId,
    classroomData: {
      'subject': 'Computer Science',
      'grade_level': '10',
      'capacity': 30,
    },
  ),
);
// Receives: ClassroomCreated(classroomId: String, classroomData: Map)
```

### Create Lesson
```dart
context.read<TeacherBloc>().add(
  CreateLessonRequested(
    teacherId: userId,
    lessonData: {
      'classroom_id': 'room_123',
      'title': 'Arrays and Lists',
      'content': '# Lesson markdown here',
      'duration_minutes': 45,
    },
  ),
);
// Receives: LessonCreated(lessonId: String, lessonData: Map)
```

### Create Quiz
```dart
context.read<TeacherBloc>().add(
  CreateQuizRequested(
    teacherId: userId,
    quizData: {
      'classroom_id': 'room_123',
      'title': 'Arrays Quiz',
      'questions': [
        {
          'question': 'What is an array?',
          'type': 'multiple_choice',
          'options': ['Option A', 'Option B', 'Option C'],
          'correct_answer': 0,
          'points': 1,
        },
      ],
      'passing_score': 70,
    },
  ),
);
// Receives: QuizCreated(quizId: String, quizData: Map)
```

### Get Quiz Results
```dart
context.read<TeacherBloc>().add(
  GetQuizResultsRequested(quizId: 'quiz_123'),
);
// Receives: QuizResultsLoaded(results: List)
```

### Get Analytics
```dart
context.read<TeacherBloc>().add(
  GetClassroomAnalyticsRequested(classroomId: 'room_123'),
);
// Receives: ClassroomAnalyticsLoaded(analytics: Map)
```

## Handling Responses

### Dashboard Response Example
```json
{
  "total_classrooms": 5,
  "total_students": 120,
  "total_lessons": 45,
  "total_quizzes": 12,
  "recent_activity": [
    {
      "type": "Quiz Attempt",
      "student_name": "John Doe",
      "timestamp": "2 hours ago"
    }
  ]
}
```

### Classroom Response Example
```json
{
  "classroom_id": "cls_123",
  "subject": "Computer Science",
  "grade_level": "10",
  "class_code": "CS101X",
  "capacity": 30,
  "student_count": 28,
  "created_at": "2024-01-15T10:00:00Z"
}
```

### Lesson Response Example
```json
{
  "lesson_id": "les_123",
  "classroom_id": "cls_123",
  "title": "Arrays and Lists",
  "content": "# Markdown content...",
  "duration_minutes": 45,
  "view_count": 5,
  "is_published": true,
  "rating": 4.5,
  "created_at": "2024-01-15T10:00:00Z"
}
```

## All 30+ Available Operations

### Teacher (5 operations)
- `GetTeacherProfileRequested` → `TeacherProfileLoaded`
- `RegisterTeacherRequested` → `TeacherRegistered`
- `UpdateTeacherRequested` → `TeacherUpdated`
- `GetTeacherStatisticsRequested` → `StatisticsLoaded`
- `GetTeacherDashboardRequested` → `DashboardLoaded`

### Classroom (5 operations)
- `CreateClassroomRequested` → `ClassroomCreated`
- `GetTeacherClassroomsRequested` → `ClassroomsLoaded`
- `GetClassroomDetailsRequested` → `ClassroomDetailsLoaded`
- `UpdateClassroomRequested` → `ClassroomUpdated`
- `DeleteClassroomRequested` → `ClassroomDeleted`

### Lesson (5 operations)
- `CreateLessonRequested` → `LessonCreated`
- `GetClassroomLessonsRequested` → `LessonsLoaded`
- `PublishLessonRequested` → `LessonPublished`

### Quiz (5 operations)
- `CreateQuizRequested` → `QuizCreated`
- `GetClassroomQuizzesRequested` → `QuizzesLoaded`
- `GetQuizResultsRequested` → `QuizResultsLoaded`

### Student (2 operations)
- `GetClassroomStudentsRequested` → `StudentsLoaded`
- `GetClassroomAnalyticsRequested` → `ClassroomAnalyticsLoaded`

## Error Handling (Universal)

All errors come as `TeacherError` state:

```dart
if (state is TeacherError) {
  print(state.message); // Contains error description
  
  // Show error to user
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(state.message)),
  );
}
```

Common error messages:
- "Network error" - No internet
- "Unauthorized" - Firebase token issue
- "Bad request" - Invalid data
- "Not found" - Resource doesn't exist
- "Server error" - Backend issue

## Pro Tips

### 1. Always Use WidgetsBinding for initState Data Loading
```dart
WidgetsBinding.instance.addPostFrameCallback((_) {
  // Load data here, not directly in initState
});
```

### 2. Get User ID Early
```dart
final userId = FirebaseAuth.instance.currentUser?.uid ?? '';
```

### 3. Show Loading While Submitting
```dart
SizedBox(
  width: double.infinity,
  child: ElevatedButton(
    onPressed: _isLoading ? null : _submitForm,  // Disable while loading
    child: _isLoading
        ? const SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(),
          )
        : const Text('Submit'),
  ),
);
```

### 4. Combine BlocListener + BlocBuilder
```dart
BlocListener<TeacherBloc, TeacherState>(
  listener: (context, state) {
    // Side effects (snackbars, navigation)
    if (state is ClassroomCreated) {
      Navigator.pop(context);
    }
  },
  child: BlocBuilder<TeacherBloc, TeacherState>(
    builder: (context, state) {
      // UI rendering
      if (state is ClassroomCreated) {
        return SuccessWidget();
      }
      return LoadingWidget();
    },
  ),
);
```

## Testing API Endpoints

### Using Swagger UI (Recommended)
1. Go to `http://localhost:8000/docs`
2. Click on any endpoint
3. Click "Try it out"
4. Enter parameters
5. Click "Execute"
6. See response below

### Using curl
```bash
# Get all classrooms
curl -H "Authorization: Bearer YOUR_TOKEN" \
  http://localhost:8000/api/classrooms/teacher/USER_ID

# Create classroom
curl -X POST http://localhost:8000/api/classrooms/create \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"subject":"CS","grade_level":"10","capacity":30}'
```

## Switching Between Dev and Production

### For Development (Default)
Backend at `http://localhost:8000/api`
Everything works as-is!

### For Production
When ready to deploy:

1. Deploy backend to production (Google Cloud Run, AWS, etc.)
2. Update `backend_config.dart`:
   ```dart
   static const String prodBaseUrl = 'https://your-api.com/api';
   ```
3. Update DI container in `injection_container.dart`:
   ```dart
   BackendConfig.getBaseUrl(isDevelopment: false)  // Change to false
   ```

## Troubleshooting

### "Connection refused" Error
```
❌ Backend not running
✅ Solution: Run uvicorn command above
```

### "Unauthorized" Error
```
❌ Firebase token missing or expired
✅ Solution: Make sure user is logged in
```

### No data showing
```
❌ Check if state is being emitted
✅ Solution: Add print statements in BlocListener to debug
```

### API docs not loading
```
❌ Backend not running or wrong port
✅ Solution: Check http://localhost:8000/docs is accessible
```

## Next Steps

1. **[Basic]** Create your first teacher screen using the examples above
2. **[Intermediate]** Build classroom management UI
3. **[Advanced]** Create lesson editor with markdown support
4. **[Expert]** Build quiz builder interface
5. **[Pro]** Add real-time features with Firestore listeners

## Files to Read

1. **`TEACHER_BLOC_QUICK_REFERENCE.md`** - All available operations
2. **`teacher_integration_example.dart`** - Working code examples
3. **`BACKEND_INTEGRATION_CHECKLIST.md`** - Detailed setup
4. **`http://localhost:8000/docs`** - API documentation

## Support

### Quick Questions
→ Check `TEACHER_BLOC_QUICK_REFERENCE.md`

### Code Examples
→ Check `teacher_integration_example.dart`

### Setup Issues
→ Check `BACKEND_INTEGRATION_CHECKLIST.md`

### API Details
→ Visit `http://localhost:8000/docs`

---

**You're all set!** Start building your teacher screens now! 🎓

Need help? Check any of the documentation files or the example implementations.
