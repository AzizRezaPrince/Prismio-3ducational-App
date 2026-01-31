import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../lessons/domain/entities/lesson_entity.dart';
import '../../domain/entities/subject_entity.dart';
import '../../domain/entities/explore_model_entity.dart';
import '../../domain/repositories/explore_repository.dart';

/// Mock implementation of ExploreRepository for demo mode
class MockExploreRepository implements ExploreRepository {
  // Demo subjects data
  final List<SubjectEntity> _subjects = [
    SubjectEntity(
      id: 'networking',
      name: 'Networking',
      description: 'Computer networks, protocols, and communication systems',
      iconName: 'lan',
      modelCount: 8,
      lessonCount: 12,
      color: '#3B82F6',
      sortOrder: 1,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
    ),
    SubjectEntity(
      id: 'electronics',
      name: 'Electronics',
      description: 'Digital circuits, components, and embedded systems',
      iconName: 'memory',
      modelCount: 10,
      lessonCount: 15,
      color: '#10B981',
      sortOrder: 2,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
    ),
    SubjectEntity(
      id: 'os',
      name: 'Operating Systems',
      description: 'Process management, memory, file systems, and scheduling',
      iconName: 'computer',
      modelCount: 6,
      lessonCount: 10,
      color: '#EC4899',
      sortOrder: 3,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
    ),
    SubjectEntity(
      id: 'architecture',
      name: 'Computer Architecture',
      description: 'CPU design, pipelines, cache memory, and system buses',
      iconName: 'developer_board',
      modelCount: 7,
      lessonCount: 11,
      color: '#F59E0B',
      sortOrder: 4,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
    ),
    SubjectEntity(
      id: 'algorithms',
      name: 'Algorithms',
      description: 'Data structures, sorting, searching, and graph algorithms',
      iconName: 'account_tree',
      modelCount: 5,
      lessonCount: 8,
      color: '#8B5CF6',
      sortOrder: 5,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
    ),
  ];

  // Demo models data with VERIFIED REAL Sketchfab UIDs from public models
  // These UIDs are confirmed working from actual public models on Sketchfab
  final List<ExploreModelEntity> _models = [
    // Networking models - using real Sketchfab models
    ExploreModelEntity(
      id: 'model_router_1',
      name: 'Network Router',
      description:
          'A detailed 3D model of a modern network router showing internal components and ports.',
      subjectId: 'networking',
      subjectName: 'Networking',
      sketchfabUid:
          'e3b7381cdd5545bfb43ea8eeac29fd1e', // REAL: Gadget - Blackbox - Router
      thumbnailUrl:
          'https://images.unsplash.com/photo-1544197150-b99a580bb7a8?w=400',
      authorName: 're1monsen',
      lessonIds: ['lesson_net_1', 'lesson_net_2'],
      tags: ['router', 'networking', 'hardware'],
      viewCount: 1250,
      rating: 4.5,
      ratingCount: 45,
      isFeatured: true,
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      updatedAt: DateTime.now(),
    ),
    ExploreModelEntity(
      id: 'model_switch_1',
      name: 'Server Console',
      description: 'Server with console for network and system administration.',
      subjectId: 'networking',
      subjectName: 'Networking',
      sketchfabUid:
          'f24594ece9634cec9c1210c041838371', // REAL: Server V2 +console
      thumbnailUrl:
          'https://images.unsplash.com/photo-1558494949-ef010cbdcc31?w=400',
      authorName: 'FlevasGR',
      lessonIds: ['lesson_net_3'],
      tags: ['server', 'console', 'networking'],
      viewCount: 890,
      rating: 4.3,
      ratingCount: 32,
      isFeatured: false,
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
      updatedAt: DateTime.now(),
    ),
    ExploreModelEntity(
      id: 'model_server_rack',
      name: 'Circuit Board',
      description: 'Detailed circuit board with electronic components.',
      subjectId: 'networking',
      subjectName: 'Networking',
      sketchfabUid: '7d667eb9648d48bb9a91cd7d2ca456c8', // REAL: Circuit Board
      thumbnailUrl:
          'https://images.unsplash.com/photo-1558494949-ef010cbdcc31?w=400',
      authorName: 'Daedron',
      lessonIds: ['lesson_net_4', 'lesson_net_5'],
      tags: ['circuit', 'board', 'electronics'],
      viewCount: 2100,
      rating: 4.8,
      ratingCount: 78,
      isFeatured: true,
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      updatedAt: DateTime.now(),
    ),

    // Electronics models - using real Sketchfab models
    ExploreModelEntity(
      id: 'model_cpu_1',
      name: 'Motherboard + Components',
      description:
          'Detailed motherboard with CPU, RAM slots, and expansion cards.',
      subjectId: 'electronics',
      subjectName: 'Electronics',
      sketchfabUid:
          '3bc94057328243d4b341a55f59160f8a', // REAL: MotherBoard + Components
      thumbnailUrl:
          'https://images.unsplash.com/photo-1591799264318-7e6ef8ddb7ea?w=400',
      authorName: 'DanielCardonaArt',
      lessonIds: ['lesson_elec_1', 'lesson_elec_2', 'lesson_elec_3'],
      tags: ['motherboard', 'cpu', 'components'],
      viewCount: 3500,
      rating: 4.9,
      ratingCount: 156,
      isFeatured: true,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      updatedAt: DateTime.now(),
    ),
    ExploreModelEntity(
      id: 'model_motherboard_1',
      name: 'Vintage Computer',
      description:
          'Mac 512K Computer from 1984 - a piece of computing history.',
      subjectId: 'electronics',
      subjectName: 'Electronics',
      sketchfabUid:
          '5d6c93e4c5e840e6a5b6f2f88dde5604', // REAL: Mac 512K Computer 1984
      thumbnailUrl:
          'https://images.unsplash.com/photo-1518770660439-4636190af475?w=400',
      authorName: 'shrednector',
      lessonIds: ['lesson_elec_4'],
      tags: ['mac', 'vintage', 'computer'],
      viewCount: 1800,
      rating: 4.6,
      ratingCount: 67,
      isFeatured: true,
      createdAt: DateTime.now().subtract(const Duration(days: 8)),
      updatedAt: DateTime.now(),
    ),
    ExploreModelEntity(
      id: 'model_ram_1',
      name: 'Circuit Board Module',
      description:
          'Electronic circuit board with detailed components and traces.',
      subjectId: 'electronics',
      subjectName: 'Electronics',
      sketchfabUid: '7d667eb9648d48bb9a91cd7d2ca456c8', // REAL: Circuit Board
      thumbnailUrl:
          'https://images.unsplash.com/photo-1562976540-1502c2145186?w=400',
      authorName: 'Daedron',
      lessonIds: ['lesson_elec_5', 'lesson_elec_6'],
      tags: ['circuit', 'board', 'pcb'],
      viewCount: 1200,
      rating: 4.4,
      ratingCount: 43,
      isFeatured: false,
      createdAt: DateTime.now().subtract(const Duration(days: 12)),
      updatedAt: DateTime.now(),
    ),

    // Operating Systems models - using Littlest Tokyo (good animated demo model)
    ExploreModelEntity(
      id: 'model_process_tree',
      name: 'System Visualization',
      description:
          'Interactive visualization demonstrating complex system architecture.',
      subjectId: 'os',
      subjectName: 'Operating Systems',
      sketchfabUid:
          '94b24a60dc1b48248de50bf087c0f042', // REAL: Littlest Tokyo (animated demo)
      thumbnailUrl:
          'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=400',
      authorName: 'glenatron',
      lessonIds: ['lesson_os_1', 'lesson_os_2'],
      tags: ['visualization', 'system', 'demo'],
      viewCount: 980,
      rating: 4.7,
      ratingCount: 52,
      isFeatured: true,
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
      updatedAt: DateTime.now(),
    ),
    ExploreModelEntity(
      id: 'model_memory_layout',
      name: 'Server Infrastructure',
      description: 'Server and console infrastructure for OS concepts.',
      subjectId: 'os',
      subjectName: 'Operating Systems',
      sketchfabUid:
          'f24594ece9634cec9c1210c041838371', // REAL: Server V2 +console
      thumbnailUrl:
          'https://images.unsplash.com/photo-1558494949-ef010cbdcc31?w=400',
      authorName: 'FlevasGR',
      lessonIds: ['lesson_os_3'],
      tags: ['server', 'infrastructure', 'hardware'],
      viewCount: 750,
      rating: 4.5,
      ratingCount: 38,
      isFeatured: false,
      createdAt: DateTime.now().subtract(const Duration(days: 14)),
      updatedAt: DateTime.now(),
    ),

    // Architecture models
    ExploreModelEntity(
      id: 'model_pipeline',
      name: 'Hardware Components',
      description:
          'Complete motherboard showing CPU pipeline and hardware architecture.',
      subjectId: 'architecture',
      subjectName: 'Computer Architecture',
      sketchfabUid:
          '3bc94057328243d4b341a55f59160f8a', // REAL: MotherBoard + Components
      thumbnailUrl:
          'https://images.unsplash.com/photo-1518770660439-4636190af475?w=400',
      authorName: 'DanielCardonaArt',
      lessonIds: ['lesson_arch_1', 'lesson_arch_2', 'lesson_arch_3'],
      tags: ['motherboard', 'architecture', 'hardware'],
      viewCount: 1650,
      rating: 4.8,
      ratingCount: 89,
      isFeatured: true,
      createdAt: DateTime.now().subtract(const Duration(days: 6)),
      updatedAt: DateTime.now(),
    ),
    ExploreModelEntity(
      id: 'model_cache',
      name: 'Retro Computing',
      description:
          'Classic Mac computer demonstrating early cache and memory design.',
      subjectId: 'architecture',
      subjectName: 'Computer Architecture',
      sketchfabUid:
          '5d6c93e4c5e840e6a5b6f2f88dde5604', // REAL: Mac 512K Computer 1984
      thumbnailUrl:
          'https://images.unsplash.com/photo-1591799264318-7e6ef8ddb7ea?w=400',
      authorName: 'shrednector',
      lessonIds: ['lesson_arch_4'],
      tags: ['mac', 'retro', 'history'],
      viewCount: 1100,
      rating: 4.6,
      ratingCount: 54,
      isFeatured: false,
      createdAt: DateTime.now().subtract(const Duration(days: 9)),
      updatedAt: DateTime.now(),
    ),

    // Algorithms models - using animated demo model
    ExploreModelEntity(
      id: 'model_binary_tree',
      name: 'Algorithm Visualization',
      description:
          'Interactive animated visualization for understanding algorithmic concepts.',
      subjectId: 'algorithms',
      subjectName: 'Algorithms',
      sketchfabUid:
          '94b24a60dc1b48248de50bf087c0f042', // REAL: Littlest Tokyo (animated)
      thumbnailUrl:
          'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=400',
      authorName: 'glenatron',
      lessonIds: ['lesson_algo_1', 'lesson_algo_2'],
      tags: ['visualization', 'animation', 'demo'],
      viewCount: 2200,
      rating: 4.9,
      ratingCount: 112,
      isFeatured: true,
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
      updatedAt: DateTime.now(),
    ),
    ExploreModelEntity(
      id: 'model_graph',
      name: 'Graph Algorithms',
      description:
          'Interactive graph network visualization for algorithm concepts.',
      subjectId: 'algorithms',
      subjectName: 'Algorithms',
      sketchfabUid:
          'e3b7381cdd5545bfb43ea8eeac29fd1e', // REAL: Gadget - Blackbox - Router (network-like)
      thumbnailUrl:
          'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=400',
      authorName: 're1monsen',
      lessonIds: ['lesson_algo_3'],
      tags: ['graph', 'network', 'visualization'],
      viewCount: 1450,
      rating: 4.7,
      ratingCount: 68,
      isFeatured: false,
      createdAt: DateTime.now().subtract(const Duration(days: 11)),
      updatedAt: DateTime.now(),
    ),
  ];

  // Demo lessons for linked content
  final List<LessonEntity> _demoLessons = [
    LessonEntity(
      id: 'lesson_net_1',
      title: 'Introduction to Network Routing',
      description:
          'Learn the fundamentals of how routers direct network traffic.',
      content: 'Full lesson content here...',
      authorId: 'author_1',
      authorName: 'Dr. Network',
      category: 'networking',
      tags: ['routing', 'networking', 'beginner'],
      difficulty: 'beginner',
      durationMinutes: 25,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1544197150-b99a580bb7a8?w=400',
      modelIds: ['model_router_1'],
      viewCount: 500,
      rating: 4.5,
      ratingCount: 25,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_net_2',
      title: 'Advanced Routing Protocols',
      description: 'OSPF, BGP, and RIP explained with practical examples.',
      content: 'Full lesson content here...',
      authorId: 'author_1',
      authorName: 'Dr. Network',
      category: 'networking',
      tags: ['ospf', 'bgp', 'routing'],
      difficulty: 'advanced',
      durationMinutes: 45,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1544197150-b99a580bb7a8?w=400',
      modelIds: ['model_router_1'],
      viewCount: 320,
      rating: 4.7,
      ratingCount: 18,
      createdAt: DateTime.now().subtract(const Duration(days: 25)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_net_3',
      title: 'Network Security Fundamentals',
      description:
          'Understanding firewalls, encryption, and network security protocols.',
      content: 'Full lesson content here...',
      authorId: 'author_1',
      authorName: 'Dr. Network',
      category: 'networking',
      tags: ['security', 'firewall', 'networking'],
      difficulty: 'intermediate',
      durationMinutes: 40,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1558494949-ef010cbdcc31?w=400',
      modelIds: ['model_firewall_1'],
      viewCount: 420,
      rating: 4.6,
      ratingCount: 22,
      createdAt: DateTime.now().subtract(const Duration(days: 22)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_net_4',
      title: 'Ethernet and LAN Technologies',
      description:
          'Learn about switches, VLANs, and local area network design.',
      content: 'Full lesson content here...',
      authorId: 'author_1',
      authorName: 'Dr. Network',
      category: 'networking',
      tags: ['ethernet', 'switch', 'lan'],
      difficulty: 'beginner',
      durationMinutes: 30,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1605745341112-85968b19335b?w=400',
      modelIds: ['model_switch_1'],
      viewCount: 380,
      rating: 4.4,
      ratingCount: 19,
      createdAt: DateTime.now().subtract(const Duration(days: 18)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_net_5',
      title: 'Advanced Switching Concepts',
      description: 'STP, VTP, and enterprise switching architectures.',
      content: 'Full lesson content here...',
      authorId: 'author_1',
      authorName: 'Dr. Network',
      category: 'networking',
      tags: ['stp', 'vlan', 'switch'],
      difficulty: 'advanced',
      durationMinutes: 50,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1605745341112-85968b19335b?w=400',
      modelIds: ['model_switch_1'],
      viewCount: 290,
      rating: 4.8,
      ratingCount: 15,
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_elec_1',
      title: 'CPU Fundamentals',
      description: 'Understanding processor architecture and execution cycles.',
      content: 'Full lesson content here...',
      authorId: 'author_2',
      authorName: 'Prof. Silicon',
      category: 'electronics',
      tags: ['cpu', 'processor', 'architecture'],
      difficulty: 'intermediate',
      durationMinutes: 35,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1591799264318-7e6ef8ddb7ea?w=400',
      modelIds: ['model_cpu_1'],
      viewCount: 780,
      rating: 4.8,
      ratingCount: 42,
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_elec_2',
      title: 'CPU Pipeline Architecture',
      description: 'Learn about instruction pipelining and parallel execution.',
      content: 'Full lesson content here...',
      authorId: 'author_2',
      authorName: 'Prof. Silicon',
      category: 'electronics',
      tags: ['cpu', 'pipeline', 'architecture'],
      difficulty: 'advanced',
      durationMinutes: 45,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1591799264318-7e6ef8ddb7ea?w=400',
      modelIds: ['model_cpu_1'],
      viewCount: 520,
      rating: 4.7,
      ratingCount: 28,
      createdAt: DateTime.now().subtract(const Duration(days: 17)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_elec_3',
      title: 'CPU Cache Memory',
      description: 'Understanding L1, L2, L3 cache and memory hierarchy.',
      content: 'Full lesson content here...',
      authorId: 'author_2',
      authorName: 'Prof. Silicon',
      category: 'electronics',
      tags: ['cpu', 'cache', 'memory'],
      difficulty: 'intermediate',
      durationMinutes: 35,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1591799264318-7e6ef8ddb7ea?w=400',
      modelIds: ['model_cpu_1'],
      viewCount: 450,
      rating: 4.6,
      ratingCount: 24,
      createdAt: DateTime.now().subtract(const Duration(days: 14)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_elec_4',
      title: 'GPU Architecture Basics',
      description: 'Introduction to graphics processing unit architecture.',
      content: 'Full lesson content here...',
      authorId: 'author_2',
      authorName: 'Prof. Silicon',
      category: 'electronics',
      tags: ['gpu', 'graphics', 'architecture'],
      difficulty: 'intermediate',
      durationMinutes: 40,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1587202372775-e229f172b9d7?w=400',
      modelIds: ['model_gpu_1'],
      viewCount: 680,
      rating: 4.9,
      ratingCount: 35,
      createdAt: DateTime.now().subtract(const Duration(days: 12)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_elec_5',
      title: 'RAM and Memory Types',
      description: 'DDR, SDRAM, and understanding memory specifications.',
      content: 'Full lesson content here...',
      authorId: 'author_2',
      authorName: 'Prof. Silicon',
      category: 'electronics',
      tags: ['ram', 'memory', 'hardware'],
      difficulty: 'beginner',
      durationMinutes: 30,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1562976540-1502c2145186?w=400',
      modelIds: ['model_ram_1'],
      viewCount: 560,
      rating: 4.5,
      ratingCount: 30,
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_elec_6',
      title: 'Memory Timing and Latency',
      description: 'Understanding CAS latency and memory performance.',
      content: 'Full lesson content here...',
      authorId: 'author_2',
      authorName: 'Prof. Silicon',
      category: 'electronics',
      tags: ['ram', 'latency', 'performance'],
      difficulty: 'advanced',
      durationMinutes: 35,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1562976540-1502c2145186?w=400',
      modelIds: ['model_ram_1'],
      viewCount: 320,
      rating: 4.7,
      ratingCount: 18,
      createdAt: DateTime.now().subtract(const Duration(days: 8)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_os_1',
      title: 'Operating System Concepts',
      description: 'Introduction to OS kernels and system calls.',
      content: 'Full lesson content here...',
      authorId: 'author_3',
      authorName: 'Dr. System',
      category: 'operating systems',
      tags: ['os', 'kernel', 'system'],
      difficulty: 'intermediate',
      durationMinutes: 40,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1518432031352-d6fc5c10da5a?w=400',
      modelIds: ['model_cpu_1'],
      viewCount: 720,
      rating: 4.6,
      ratingCount: 38,
      createdAt: DateTime.now().subtract(const Duration(days: 28)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_os_2',
      title: 'Process Management',
      description: 'Understanding processes, threads, and scheduling.',
      content: 'Full lesson content here...',
      authorId: 'author_3',
      authorName: 'Dr. System',
      category: 'operating systems',
      tags: ['process', 'threads', 'scheduling'],
      difficulty: 'intermediate',
      durationMinutes: 45,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1518432031352-d6fc5c10da5a?w=400',
      modelIds: ['model_cpu_1'],
      viewCount: 580,
      rating: 4.7,
      ratingCount: 32,
      createdAt: DateTime.now().subtract(const Duration(days: 26)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_os_3',
      title: 'Memory Management',
      description: 'Virtual memory, paging, and memory allocation.',
      content: 'Full lesson content here...',
      authorId: 'author_3',
      authorName: 'Dr. System',
      category: 'operating systems',
      tags: ['memory', 'virtual', 'paging'],
      difficulty: 'advanced',
      durationMinutes: 50,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1518432031352-d6fc5c10da5a?w=400',
      modelIds: ['model_cpu_1', 'model_ram_1'],
      viewCount: 420,
      rating: 4.8,
      ratingCount: 26,
      createdAt: DateTime.now().subtract(const Duration(days: 24)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_arch_1',
      title: 'Computer Architecture Overview',
      description: 'Introduction to computer organization and architecture.',
      content: 'Full lesson content here...',
      authorId: 'author_4',
      authorName: 'Prof. Architecture',
      category: 'architecture',
      tags: ['architecture', 'computer', 'organization'],
      difficulty: 'beginner',
      durationMinutes: 30,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1518770660439-4636190af475?w=400',
      modelIds: ['model_motherboard_1'],
      viewCount: 890,
      rating: 4.5,
      ratingCount: 45,
      createdAt: DateTime.now().subtract(const Duration(days: 35)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_arch_2',
      title: 'Instruction Set Architecture',
      description: 'RISC vs CISC and instruction formats.',
      content: 'Full lesson content here...',
      authorId: 'author_4',
      authorName: 'Prof. Architecture',
      category: 'architecture',
      tags: ['isa', 'risc', 'cisc'],
      difficulty: 'intermediate',
      durationMinutes: 40,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1518770660439-4636190af475?w=400',
      modelIds: ['model_motherboard_1', 'model_cpu_1'],
      viewCount: 620,
      rating: 4.6,
      ratingCount: 33,
      createdAt: DateTime.now().subtract(const Duration(days: 32)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_arch_3',
      title: 'Bus Architecture',
      description: 'System bus, data bus, and I/O communication.',
      content: 'Full lesson content here...',
      authorId: 'author_4',
      authorName: 'Prof. Architecture',
      category: 'architecture',
      tags: ['bus', 'io', 'communication'],
      difficulty: 'intermediate',
      durationMinutes: 35,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1518770660439-4636190af475?w=400',
      modelIds: ['model_motherboard_1'],
      viewCount: 480,
      rating: 4.4,
      ratingCount: 25,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_arch_4',
      title: 'Storage Systems',
      description: 'HDD, SSD, and storage interfaces.',
      content: 'Full lesson content here...',
      authorId: 'author_4',
      authorName: 'Prof. Architecture',
      category: 'architecture',
      tags: ['storage', 'hdd', 'ssd'],
      difficulty: 'beginner',
      durationMinutes: 30,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1597852074816-d933c7d2b988?w=400',
      modelIds: ['model_ssd_1'],
      viewCount: 540,
      rating: 4.5,
      ratingCount: 28,
      createdAt: DateTime.now().subtract(const Duration(days: 27)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_algo_1',
      title: 'Introduction to Algorithms',
      description: 'Understanding algorithm complexity and analysis.',
      content: 'Full lesson content here...',
      authorId: 'author_5',
      authorName: 'Dr. Algorithm',
      category: 'algorithms',
      tags: ['algorithms', 'complexity', 'analysis'],
      difficulty: 'beginner',
      durationMinutes: 35,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1509228468518-180dd4864904?w=400',
      modelIds: [],
      viewCount: 950,
      rating: 4.7,
      ratingCount: 52,
      createdAt: DateTime.now().subtract(const Duration(days: 40)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_algo_2',
      title: 'Sorting Algorithms',
      description: 'QuickSort, MergeSort, and algorithm efficiency.',
      content: 'Full lesson content here...',
      authorId: 'author_5',
      authorName: 'Dr. Algorithm',
      category: 'algorithms',
      tags: ['sorting', 'quicksort', 'mergesort'],
      difficulty: 'intermediate',
      durationMinutes: 45,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1509228468518-180dd4864904?w=400',
      modelIds: [],
      viewCount: 820,
      rating: 4.8,
      ratingCount: 44,
      createdAt: DateTime.now().subtract(const Duration(days: 38)),
      updatedAt: DateTime.now(),
    ),
    LessonEntity(
      id: 'lesson_algo_3',
      title: 'Graph Algorithms',
      description: 'BFS, DFS, and shortest path algorithms.',
      content: 'Full lesson content here...',
      authorId: 'author_5',
      authorName: 'Dr. Algorithm',
      category: 'algorithms',
      tags: ['graph', 'bfs', 'dfs'],
      difficulty: 'advanced',
      durationMinutes: 55,
      thumbnailUrl:
          'https://images.unsplash.com/photo-1509228468518-180dd4864904?w=400',
      modelIds: [],
      viewCount: 680,
      rating: 4.9,
      ratingCount: 38,
      createdAt: DateTime.now().subtract(const Duration(days: 35)),
      updatedAt: DateTime.now(),
    ),
  ];

  @override
  Future<Either<Failure, List<SubjectEntity>>> getSubjects() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return Right(
      _subjects.where((s) => s.isActive).toList()
        ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder)),
    );
  }

  @override
  Future<Either<Failure, SubjectEntity>> getSubjectById(
    String subjectId,
  ) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final subject = _subjects.firstWhere((s) => s.id == subjectId);
      return Right(subject);
    } catch (e) {
      return const Left(ServerFailure(message: 'Subject not found'));
    }
  }

  @override
  Future<Either<Failure, List<ExploreModelEntity>>> getModelsBySubject(
    String subjectId, {
    int? limit,
    String? lastDocId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));

    var models = _models.where((m) => m.subjectId == subjectId).toList();

    if (lastDocId != null) {
      final lastIndex = models.indexWhere((m) => m.id == lastDocId);
      if (lastIndex != -1) {
        models = models.sublist(lastIndex + 1);
      }
    }

    if (limit != null && models.length > limit) {
      models = models.sublist(0, limit);
    }

    return Right(models);
  }

  @override
  Future<Either<Failure, List<ExploreModelEntity>>> getAllModels({
    int? limit,
    String? lastDocId,
    bool featuredOnly = false,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));

    var models = featuredOnly
        ? _models.where((m) => m.isFeatured).toList()
        : List<ExploreModelEntity>.from(_models);

    if (lastDocId != null) {
      final lastIndex = models.indexWhere((m) => m.id == lastDocId);
      if (lastIndex != -1) {
        models = models.sublist(lastIndex + 1);
      }
    }

    if (limit != null && models.length > limit) {
      models = models.sublist(0, limit);
    }

    return Right(models);
  }

  @override
  Future<Either<Failure, ExploreModelEntity>> getModelById(
    String modelId,
  ) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final model = _models.firstWhere((m) => m.id == modelId);
      return Right(model);
    } catch (e) {
      return const Left(ServerFailure(message: 'Model not found'));
    }
  }

  @override
  Future<Either<Failure, List<ExploreModelEntity>>> getFeaturedModels({
    int limit = 10,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final featured = _models.where((m) => m.isFeatured).take(limit).toList();
    return Right(featured);
  }

  @override
  Future<Either<Failure, List<LessonEntity>>> getLessonsByIds(
    List<String> lessonIds,
  ) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final lessons = _demoLessons
        .where((l) => lessonIds.contains(l.id))
        .toList();
    return Right(lessons);
  }

  @override
  Future<Either<Failure, ExploreSearchResult>> search(
    String query, {
    int limit = 20,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final queryLower = query.toLowerCase();

    // Search subjects
    final matchingSubjects = _subjects
        .where(
          (s) =>
              s.name.toLowerCase().contains(queryLower) ||
              s.description.toLowerCase().contains(queryLower),
        )
        .toList();

    // Search models
    final matchingModels = _models
        .where(
          (m) =>
              m.name.toLowerCase().contains(queryLower) ||
              m.description.toLowerCase().contains(queryLower) ||
              m.tags.any((t) => t.toLowerCase().contains(queryLower)),
        )
        .toList();

    // Search lessons
    final matchingLessons = _demoLessons
        .where(
          (l) =>
              l.title.toLowerCase().contains(queryLower) ||
              l.description.toLowerCase().contains(queryLower) ||
              l.tags.any((t) => t.toLowerCase().contains(queryLower)),
        )
        .toList();

    return Right(
      ExploreSearchResult(
        subjects: matchingSubjects.take(limit ~/ 3).toList(),
        models: matchingModels.take(limit ~/ 2).toList(),
        lessons: matchingLessons.take(limit ~/ 3).toList(),
      ),
    );
  }

  @override
  Future<Either<Failure, void>> incrementModelViewCount(String modelId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    // In demo mode, just succeed without actually incrementing
    return const Right(null);
  }
}
