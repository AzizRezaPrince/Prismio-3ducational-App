// Script to add mock meeting data to Firestore
// Run with: firebase functions:shell, then type:
// > const admin = require('firebase-admin');
// > admin.initializeApp();
// > require('./add_mock_meetings.js').addMockMeetings()

const admin = require('firebase-admin');

async function addMockMeetings() {
    const db = admin.firestore();
    const now = new Date();

    const meetings = [
        {
            classroomId: 'class1',
            title: 'Data Structures Live Class',
            description: 'Introduction to linked lists and arrays. Learn the fundamentals of data structures.',
            startTime: new Date(now.getTime() - 5 * 60000), // 5 minutes ago
            endTime: new Date(now.getTime() + 55 * 60000), // 55 minutes from now
            meetingLink: 'https://meet.jitsi.org/prismio-datastruct',
            status: 'active',
            instructorId: 'instructor1',
            instructorName: 'Prof. John Smith',
            participants: [
                {
                    userId: 'instructor1',
                    userName: 'Prof. John Smith',
                    userRole: 'instructor',
                    joinedAt: new Date(now.getTime() - 4 * 60000),
                    isActive: true,
                },
                {
                    userId: 'student1',
                    userName: 'Alice Johnson',
                    userRole: 'student',
                    joinedAt: new Date(now.getTime() - 2 * 60000),
                    isActive: true,
                },
                {
                    userId: 'student2',
                    userName: 'Bob Williams',
                    userRole: 'student',
                    joinedAt: new Date(now.getTime() - 1 * 60000),
                    isActive: true,
                },
            ],
            recordingUrl: null,
            createdAt: new Date(now.getTime() - 30 * 60000), // 30 minutes ago
            updatedAt: new Date(),
            allowScreenShare: true,
            allowRecording: true,
            enableChat: true,
        },
        {
            classroomId: 'class1',
            title: 'Algorithms Discussion',
            description: 'Deep dive into binary search and sorting algorithms. Optimal solutions and complexity analysis.',
            startTime: new Date(now.getTime() + 2 * 60 * 60000), // 2 hours from now
            endTime: new Date(now.getTime() + 3 * 60 * 60000), // 3 hours from now
            meetingLink: 'https://meet.jitsi.org/prismio-algo',
            status: 'scheduled',
            instructorId: 'instructor2',
            instructorName: 'Dr. Sarah Brown',
            participants: [],
            recordingUrl: null,
            createdAt: new Date(now.getTime() - 60 * 60000), // 1 hour ago
            updatedAt: new Date(),
            allowScreenShare: true,
            allowRecording: true,
            enableChat: true,
        },
        {
            classroomId: 'class2',
            title: 'Database Design Basics',
            description: 'Understanding database normalization, tables, and relationships.',
            startTime: new Date(now.getTime() + 6 * 60 * 60000), // 6 hours from now
            endTime: new Date(now.getTime() + 7 * 60 * 60000), // 7 hours from now
            meetingLink: 'https://meet.jitsi.org/prismio-database',
            status: 'scheduled',
            instructorId: 'instructor3',
            instructorName: 'Prof. Mike Davis',
            participants: [],
            recordingUrl: null,
            createdAt: new Date(),
            updatedAt: new Date(),
            allowScreenShare: true,
            allowRecording: true,
            enableChat: true,
        },
        {
            classroomId: 'class1',
            title: 'Object-Oriented Programming Principles',
            description: 'Encapsulation, inheritance, and polymorphism. Real-world examples.',
            startTime: new Date(now.getTime() + 1 * 60 * 60000), // 1 hour from now
            endTime: new Date(now.getTime() + 2 * 60 * 60000), // 2 hours from now
            meetingLink: 'https://meet.jitsi.org/prismio-oop',
            status: 'scheduled',
            instructorId: 'instructor1',
            instructorName: 'Prof. John Smith',
            participants: [],
            recordingUrl: null,
            createdAt: new Date(),
            updatedAt: new Date(),
            allowScreenShare: true,
            allowRecording: true,
            enableChat: true,
        },
    ];

    try {
        const batch = db.batch();

        for (const meeting of meetings) {
            const docRef = db.collection('video_meetings').doc();
            batch.set(docRef, meeting);
            console.log(`Prepared meeting: ${meeting.title}`);
        }

        await batch.commit();
        console.log(`✅ Successfully added ${meetings.length} mock meetings to Firestore!`);
    } catch (error) {
        console.error('❌ Error adding mock meetings:', error);
    }
}

module.exports = { addMockMeetings };
