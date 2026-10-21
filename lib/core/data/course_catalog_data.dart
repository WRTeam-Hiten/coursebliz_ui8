// ────────────────────────────────────────────────────────────────
// CourseCatalogData
// The demo course catalogue CourseCatalogRepository serves: Home's featured,
// course list and recommended cards (taken from the Figma design), what the
// filters know about the recommended ones, and every category's listing. Art
// & Design is the Figma frame; every other category has a title, filter chips
// and three courses made up to match its topic, with the design's own course
// illustrations reused as thumbnails. Each listed course also carries what the
// filters pick it by (its level, teaching language and the chips it belongs
// to).
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/category_ids.dart';
import 'package:foxora/core/constants/course_ids.dart';
import 'package:foxora/core/data/models/category_listing.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/data/models/course_facts.dart';
import 'package:foxora/core/data/models/course_filter_options.dart';

abstract final class CourseCatalogData {
  // Home's "Featured" carousel.
  static const List<Course> featured = [
    Course(
      imageAsset: AppAssets.homeFeatured1,
      title: 'Basic of Art Design | Beginner Friendly',
      rating: 4.6,
      durationDays: 16,
      students: 8420,
      price: 49.99,
      originalPrice: 99.99,
    ),
    Course(
      imageAsset: AppAssets.homeFeatured2,
      title: 'Advance Marketing and Social Engagement Skills',
      rating: 4.4,
      durationDays: 24,
      students: 11075,
      price: 44.99,
      originalPrice: 79.99,
    ),
    Course(
      imageAsset: AppAssets.homeFeatured3,
      title: 'Digital Painting Essentials | Crash-Course',
      rating: 4.7,
      durationDays: 9,
      students: 5310,
      price: 27.99,
      originalPrice: 49.99,
    ),
  ];

  // Home's "Courses" list.
  static const List<Course> homeCourses = [
    Course(
      imageAsset: AppAssets.homeCourseIllustrations,
      id: CourseIds.basicIllustrationsDesign,
      title: 'Basic of Illustrations Design | Crash-Course',
      rating: 4.5,
      durationDays: 18,
      students: 15630,
      price: 34.99,
      originalPrice: 59.99,
    ),
    Course(
      imageAsset: AppAssets.homeCourseFigma,
      id: CourseIds.basicFigmaDesign,
      title: 'Basic of Figma Design | Crash-Course',
      rating: 4.8,
      durationDays: 14,
      students: 23105,
      price: 29.99,
      originalPrice: 54.99,
    ),
    Course(
      imageAsset: AppAssets.homeCourseLogo,
      id: CourseIds.basicLogoDesign,
      title: 'Basic of Logo Design | Crash-Course',
      rating: 4.2,
      durationDays: 10,
      students: 4890,
      price: 19.99,
      originalPrice: 39.99,
    ),
  ];

  // The "Most Recommended" strip on Home and Explore. The fourth card reuses
  // the third featured course's image.
  static const List<Course> recommended = [
    Course(
      imageAsset: AppAssets.homeRecommended1,
      id: CourseIds.advanceUxDesign,
      title: 'Advance UX Design Crash Course | Figma',
      rating: 4.6,
      durationDays: 30,
      students: 12480,
      price: 49.99,
      originalPrice: 89.99,
    ),
    Course(
      imageAsset: AppAssets.homeRecommended2,
      id: CourseIds.graphicsAssetsDesign,
      title: 'Basic Of Graphics and Assets Design',
      rating: 4.3,
      durationDays: 21,
      students: 6215,
      price: 24.99,
      originalPrice: 44.99,
    ),
    Course(
      imageAsset: AppAssets.homeRecommended3,
      id: CourseIds.productDesignBasics,
      title: 'Product Design Basics',
      rating: 4.7,
      durationDays: 28,
      students: 18940,
      price: 54.99,
      originalPrice: 94.99,
    ),
    Course(
      imageAsset: AppAssets.homeFeatured3,
      id: CourseIds.advanceGraphicDesign,
      title: 'Advance Graphic Design Crash Course',
      rating: 4.4,
      durationDays: 35,
      students: 9372,
      price: 59.99,
      originalPrice: 109.99,
    ),
  ];

  // What the filters know about the recommended courses, by id.
  static const Map<String, CourseFacts> recommendedFacts = {
    CourseIds.advanceUxDesign: CourseFacts(
      categoryId: CategoryIds.artDesign,
      level: CourseLevel.advanced,
    ),
    CourseIds.graphicsAssetsDesign: CourseFacts(
      categoryId: CategoryIds.artDesign,
      level: CourseLevel.beginner,
      language: 'Hindi',
    ),
    CourseIds.productDesignBasics: CourseFacts(
      categoryId: CategoryIds.artDesign,
      level: CourseLevel.beginner,
      language: 'Spanish',
    ),
    CourseIds.advanceGraphicDesign: CourseFacts(
      categoryId: CategoryIds.artDesign,
      level: CourseLevel.advanced,
      language: 'French',
    ),
  };

  // Every category's listing, by CategoryIds value, in display order.
  static const Map<String, CatalogListing> listings = {
    CategoryIds.artDesign: CatalogListing(
      title: 'Art & Design',
      filters: ['Figma', 'Adobe Express', 'Canva', 'Photoshop', 'Illustration'],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeCourseIllustrations,
            id: CourseIds.basicIllustrationsDesign,
            title: 'Basic of Illustrations Design | Crash-Course',
            rating: 4.5,
            durationDays: 18,
            students: 15630,
            price: 34.99,
            originalPrice: 59.99,
          ),
          level: CourseLevel.beginner,
          topics: {'Illustration', 'Photoshop'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeCourseFigma,
            id: CourseIds.basicFigmaDesign,
            title: 'Basic of Figma Design | Crash-Course',
            rating: 4.8,
            durationDays: 14,
            students: 23105,
            price: 29.99,
            originalPrice: 54.99,
          ),
          level: CourseLevel.beginner,
          topics: {'Figma', 'Canva'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeCourseLogo,
            id: CourseIds.basicLogoDesign,
            title: 'Basic of Logo Design | Crash-Course',
            rating: 4.2,
            durationDays: 10,
            students: 4890,
            price: 19.99,
            originalPrice: 39.99,
          ),
          level: CourseLevel.intermediate,
          language: 'Hindi',
          topics: {'Adobe Express', 'Illustration', 'Canva'},
        ),
      ],
    ),
    CategoryIds.languageLearning: CatalogListing(
      title: 'Language Learning',
      filters: [
        'Grammar',
        'Vocabulary',
        'Pronunciation',
        'Writing',
        'Conversation',
      ],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeRecommended1,
            title: 'Spanish for Beginners | Crash-Course',
            rating: 4.7,
            durationDays: 20,
            students: 18400,
            price: 44.99,
            originalPrice: 69.99,
          ),
          level: CourseLevel.beginner,
          language: 'Spanish',
          topics: {'Grammar', 'Vocabulary', 'Conversation'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.allInstructorsPreview2,
            title: 'Everyday French Vocabulary Crash-Course',
            rating: 4.6,
            durationDays: 14,
            students: 9600,
            price: 29.99,
            originalPrice: 54.99,
          ),
          level: CourseLevel.beginner,
          language: 'French',
          topics: {'Vocabulary', 'Pronunciation'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeFeatured2,
            title: 'Japanese Hiragana and Katakana Basics',
            rating: 4.8,
            durationDays: 10,
            students: 15200,
            price: 34.99,
            originalPrice: 59.99,
          ),
          level: CourseLevel.beginner,
          language: 'Japanese',
          topics: {'Writing', 'Pronunciation'},
        ),
      ],
    ),
    CategoryIds.programmingCoding: CatalogListing(
      title: 'Programming & Coding',
      filters: ['Python', 'JavaScript', 'Java', 'C++', 'Git'],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeRecommended3,
            title: 'Python for Beginners | Crash-Course',
            rating: 4.8,
            durationDays: 21,
            students: 52300,
            price: 49.99,
            originalPrice: 69.99,
          ),
          level: CourseLevel.beginner,
          language: 'Hindi',
          topics: {'Python', 'Git'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.myCourseVideoPreview,
            title: 'JavaScript Essentials: Build Real Projects',
            rating: 4.7,
            durationDays: 18,
            students: 38700,
            price: 44.99,
            originalPrice: 84.99,
          ),
          level: CourseLevel.intermediate,
          topics: {'JavaScript', 'Git'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeCourseFigma,
            title: 'Data Structures Made Simple in Java',
            rating: 4.6,
            durationDays: 25,
            students: 21500,
            price: 54.99,
            originalPrice: 94.99,
          ),
          level: CourseLevel.advanced,
          topics: {'Java', 'C++'},
        ),
      ],
    ),
    CategoryIds.artificialIntelligence: CatalogListing(
      title: 'Artificial Intelligence',
      filters: [
        'ChatGPT',
        'Prompting',
        'Computer Vision',
        'Robotics',
        'AI Ethics',
      ],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeRecommended2,
            title: 'AI for Everyone | No Code Needed',
            rating: 4.7,
            durationDays: 8,
            students: 41200,
            price: 29.99,
            originalPrice: 39.99,
          ),
          level: CourseLevel.beginner,
          topics: {'ChatGPT', 'AI Ethics'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeRecommended3,
            title: 'Prompt Engineering Crash-Course',
            rating: 4.8,
            durationDays: 6,
            students: 36800,
            price: 24.99,
            originalPrice: 39.99,
          ),
          level: CourseLevel.intermediate,
          topics: {'ChatGPT', 'Prompting'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.allInstructorsPreview1,
            title: 'Basics of Computer Vision with Python',
            rating: 4.5,
            durationDays: 22,
            students: 8900,
            price: 59.99,
            originalPrice: 89.99,
          ),
          level: CourseLevel.advanced,
          language: 'Japanese',
          topics: {'Computer Vision', 'Robotics'},
        ),
      ],
    ),
    CategoryIds.financeAccounting: CatalogListing(
      title: 'Finance & Accounting',
      filters: ['Bookkeeping', 'Excel', 'Taxation', 'Payroll', 'Auditing'],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeFeatured2,
            title: 'Bookkeeping Basics | Beginner Friendly',
            rating: 4.6,
            durationDays: 15,
            students: 14100,
            price: 34.99,
            originalPrice: 64.99,
          ),
          level: CourseLevel.beginner,
          language: 'Hindi',
          topics: {'Bookkeeping', 'Payroll'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeCourseLogo,
            title: 'Financial Statements Made Easy',
            rating: 4.5,
            durationDays: 12,
            students: 9800,
            price: 39.99,
            originalPrice: 64.99,
          ),
          level: CourseLevel.intermediate,
          topics: {'Auditing', 'Taxation'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeRecommended1,
            title: 'Excel for Accountants Crash-Course',
            rating: 4.7,
            durationDays: 10,
            students: 17600,
            price: 29.99,
            originalPrice: 44.99,
          ),
          level: CourseLevel.intermediate,
          topics: {'Excel', 'Bookkeeping'},
        ),
      ],
    ),
    CategoryIds.businessManagement: CatalogListing(
      title: 'Business Management',
      filters: [
        'Leadership',
        'Strategy',
        'Project Management',
        'HR',
        'Operations',
      ],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.allInstructorsPreview1,
            title: 'Leadership Skills for New Managers',
            rating: 4.7,
            durationDays: 14,
            students: 22800,
            price: 44.99,
            originalPrice: 84.99,
          ),
          level: CourseLevel.beginner,
          topics: {'Leadership', 'HR'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeFeatured1,
            title: 'Project Management | Agile & Scrum Basics',
            rating: 4.8,
            durationDays: 20,
            students: 31400,
            price: 49.99,
            originalPrice: 84.99,
          ),
          level: CourseLevel.intermediate,
          language: 'Spanish',
          topics: {'Project Management', 'Operations'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeCourseLogo,
            title: 'Business Strategy in 30 Days',
            rating: 4.4,
            durationDays: 30,
            students: 7300,
            price: 54.99,
            originalPrice: 74.99,
          ),
          level: CourseLevel.advanced,
          topics: {'Strategy', 'Leadership'},
        ),
      ],
    ),
    CategoryIds.dataScience: CatalogListing(
      title: 'Data Science',
      filters: ['Python', 'SQL', 'Statistics', 'Tableau', 'Pandas'],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeRecommended3,
            title: 'Data Science with Python | Zero to Hero',
            rating: 4.8,
            durationDays: 28,
            students: 44900,
            price: 59.99,
            originalPrice: 94.99,
          ),
          level: CourseLevel.beginner,
          topics: {'Python', 'Pandas', 'Statistics'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.myCourseVideoPreview,
            title: 'SQL for Data Analysis Crash-Course',
            rating: 4.7,
            durationDays: 12,
            students: 26300,
            price: 29.99,
            originalPrice: 44.99,
          ),
          level: CourseLevel.intermediate,
          language: 'Hindi',
          topics: {'SQL'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeFeatured3,
            title: 'Data Visualization with Tableau',
            rating: 4.5,
            durationDays: 16,
            students: 11700,
            price: 39.99,
            originalPrice: 69.99,
          ),
          level: CourseLevel.intermediate,
          topics: {'Tableau', 'Statistics'},
        ),
      ],
    ),
    CategoryIds.webMobileApps: CatalogListing(
      title: 'Web & Mobile Apps',
      filters: ['React', 'Flutter', 'Swift', 'Kotlin', 'Node.js'],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeCourseFigma,
            title: 'Flutter App Development | Build 5 Apps',
            rating: 4.8,
            durationDays: 30,
            students: 33600,
            price: 54.99,
            originalPrice: 89.99,
          ),
          level: CourseLevel.intermediate,
          topics: {'Flutter', 'Kotlin'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.myCourseVideoPreview,
            title: 'React for Beginners | Crash-Course',
            rating: 4.7,
            durationDays: 16,
            students: 29100,
            price: 39.99,
            originalPrice: 59.99,
          ),
          level: CourseLevel.beginner,
          topics: {'React', 'Node.js'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeRecommended3,
            title: 'Build Your First iOS App with Swift',
            rating: 4.6,
            durationDays: 24,
            students: 12400,
            price: 49.99,
            originalPrice: 94.99,
          ),
          level: CourseLevel.beginner,
          language: 'French',
          topics: {'Swift'},
        ),
      ],
    ),
    CategoryIds.uiUxDesign: CatalogListing(
      title: 'UI & UX Design',
      filters: [
        'Wireframing',
        'Prototyping',
        'Design Systems',
        'User Research',
        'Accessibility',
      ],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeRecommended2,
            title: 'UX Research Basics | Beginner Friendly',
            rating: 4.7,
            durationDays: 14,
            students: 16200,
            price: 39.99,
            originalPrice: 69.99,
          ),
          level: CourseLevel.beginner,
          topics: {'User Research', 'Accessibility'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeFeatured3,
            title: 'Design Systems from Scratch',
            rating: 4.6,
            durationDays: 18,
            students: 9400,
            price: 44.99,
            originalPrice: 59.99,
          ),
          level: CourseLevel.advanced,
          topics: {'Design Systems', 'Prototyping'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.myCourseVideoPreview,
            title: 'Mobile App Prototyping Crash-Course',
            rating: 4.5,
            durationDays: 9,
            students: 13800,
            price: 29.99,
            originalPrice: 49.99,
          ),
          level: CourseLevel.intermediate,
          language: 'Spanish',
          topics: {'Prototyping', 'Wireframing'},
        ),
      ],
    ),
    CategoryIds.digitalMarketing: CatalogListing(
      title: 'Digital Marketing',
      filters: ['SEO', 'Social Media', 'Email', 'Google Ads', 'Analytics'],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeRecommended1,
            title: 'SEO Fundamentals | Rank Higher in 2026',
            rating: 4.6,
            durationDays: 11,
            students: 19700,
            price: 34.99,
            originalPrice: 54.99,
          ),
          level: CourseLevel.beginner,
          topics: {'SEO', 'Analytics'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeFeatured2,
            title: 'Social Media Marketing Crash-Course',
            rating: 4.5,
            durationDays: 9,
            students: 24500,
            price: 29.99,
            originalPrice: 54.99,
          ),
          level: CourseLevel.beginner,
          language: 'Spanish',
          topics: {'Social Media', 'Email'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.allInstructorsPreview2,
            title: 'Google Ads for Beginners',
            rating: 4.7,
            durationDays: 13,
            students: 15300,
            price: 39.99,
            originalPrice: 64.99,
          ),
          level: CourseLevel.beginner,
          topics: {'Google Ads', 'Analytics'},
        ),
      ],
    ),
    CategoryIds.stockTrading: CatalogListing(
      title: 'Stock Trading',
      filters: [
        'Technical Analysis',
        'Options',
        'Crypto',
        'Forex',
        'Risk Management',
      ],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeCourseLogo,
            title: 'Stock Market Basics | Beginner Friendly',
            rating: 4.6,
            durationDays: 10,
            students: 28900,
            price: 29.99,
            originalPrice: 44.99,
          ),
          level: CourseLevel.beginner,
          language: 'Hindi',
          topics: {'Technical Analysis', 'Risk Management'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeFeatured1,
            title: 'Technical Analysis Crash-Course',
            rating: 4.5,
            durationDays: 14,
            students: 16700,
            price: 39.99,
            originalPrice: 74.99,
          ),
          level: CourseLevel.intermediate,
          topics: {'Technical Analysis', 'Forex'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeRecommended2,
            title: 'Options Trading Made Simple',
            rating: 4.3,
            durationDays: 18,
            students: 8100,
            price: 49.99,
            originalPrice: 84.99,
          ),
          level: CourseLevel.advanced,
          topics: {'Options', 'Crypto', 'Risk Management'},
        ),
      ],
    ),
    CategoryIds.spokenEnglish: CatalogListing(
      title: 'Spoken English',
      filters: ['Fluency', 'Accent', 'Interviews', 'Idioms', 'Listening'],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.allInstructorsPreview2,
            title: 'Speak English Fluently in 30 Days',
            rating: 4.7,
            durationDays: 30,
            students: 63400,
            price: 24.99,
            originalPrice: 34.99,
          ),
          level: CourseLevel.beginner,
          language: 'Hindi',
          topics: {'Fluency', 'Listening'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeRecommended1,
            title: 'English for Job Interviews Crash-Course',
            rating: 4.6,
            durationDays: 7,
            students: 18200,
            price: 19.99,
            originalPrice: 34.99,
          ),
          level: CourseLevel.intermediate,
          topics: {'Interviews', 'Idioms'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeFeatured2,
            title: 'Neutral Accent Training | Daily Practice',
            rating: 4.4,
            durationDays: 21,
            students: 9500,
            price: 29.99,
            originalPrice: 44.99,
          ),
          level: CourseLevel.intermediate,
          language: 'Hindi',
          topics: {'Accent', 'Listening'},
        ),
      ],
    ),
    CategoryIds.machineLearning: CatalogListing(
      title: 'Machine Learning',
      filters: ['Deep Learning', 'TensorFlow', 'PyTorch', 'NLP', 'Regression'],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeRecommended3,
            title: 'Machine Learning A-Z | Hands-On Python',
            rating: 4.8,
            durationDays: 35,
            students: 47200,
            price: 64.99,
            originalPrice: 114.99,
          ),
          level: CourseLevel.intermediate,
          topics: {'Regression', 'TensorFlow'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.allInstructorsPreview1,
            title: 'Deep Learning with PyTorch Crash-Course',
            rating: 4.7,
            durationDays: 20,
            students: 18600,
            price: 54.99,
            originalPrice: 89.99,
          ),
          level: CourseLevel.advanced,
          topics: {'Deep Learning', 'PyTorch'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.allInstructorsPreview2,
            title: 'Natural Language Processing Basics',
            rating: 4.5,
            durationDays: 15,
            students: 10300,
            price: 44.99,
            originalPrice: 64.99,
          ),
          level: CourseLevel.intermediate,
          language: 'Japanese',
          topics: {'NLP', 'Deep Learning'},
        ),
      ],
    ),
    CategoryIds.gameCoding: CatalogListing(
      title: 'Game Coding',
      filters: ['Unity', 'Unreal', 'C#', '2D Games', 'Godot'],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeFeatured1,
            title: 'Make Your First 2D Game in Unity',
            rating: 4.7,
            durationDays: 21,
            students: 25800,
            price: 44.99,
            originalPrice: 84.99,
          ),
          level: CourseLevel.beginner,
          topics: {'Unity', '2D Games', 'C#'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeRecommended3,
            title: 'C# for Game Developers | Beginner Friendly',
            rating: 4.6,
            durationDays: 16,
            students: 14900,
            price: 34.99,
            originalPrice: 59.99,
          ),
          level: CourseLevel.beginner,
          topics: {'C#', 'Unreal'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeCourseIllustrations,
            title: 'Godot Game Jam Crash-Course',
            rating: 4.5,
            durationDays: 8,
            students: 7600,
            price: 24.99,
            originalPrice: 34.99,
          ),
          level: CourseLevel.intermediate,
          language: 'French',
          topics: {'Godot', '2D Games'},
        ),
      ],
    ),
    CategoryIds.photoVideo: CatalogListing(
      title: 'Photo & Video',
      filters: ['Lightroom', 'Premiere Pro', 'Reels', 'Lighting', 'Editing'],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeRunningCourse,
            title: 'Mobile Photography Masterclass',
            rating: 4.6,
            durationDays: 10,
            students: 21300,
            price: 29.99,
            originalPrice: 49.99,
          ),
          level: CourseLevel.intermediate,
          topics: {'Lighting', 'Editing'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.myCourseVideoPreview,
            title: 'Premiere Pro Video Editing | Crash-Course',
            rating: 4.7,
            durationDays: 18,
            students: 27100,
            price: 49.99,
            originalPrice: 74.99,
          ),
          level: CourseLevel.intermediate,
          topics: {'Premiere Pro', 'Reels', 'Editing'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeFeatured1,
            title: 'Lightroom Colour Grading Basics',
            rating: 4.5,
            durationDays: 7,
            students: 12900,
            price: 24.99,
            originalPrice: 44.99,
          ),
          level: CourseLevel.beginner,
          language: 'French',
          topics: {'Lightroom', 'Editing'},
        ),
      ],
    ),
    CategoryIds.salesStartups: CatalogListing(
      title: 'Sales & Startups',
      filters: ['Pitching', 'Fundraising', 'Negotiation', 'Growth', 'Branding'],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeFeatured2,
            title: 'Startup Basics: Idea to First Customer',
            rating: 4.7,
            durationDays: 20,
            students: 17400,
            price: 44.99,
            originalPrice: 74.99,
          ),
          level: CourseLevel.beginner,
          topics: {'Growth', 'Branding'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.allInstructorsPreview1,
            title: 'Sales Pitch Crash-Course | Close Deals',
            rating: 4.5,
            durationDays: 9,
            students: 13500,
            price: 29.99,
            originalPrice: 44.99,
          ),
          level: CourseLevel.intermediate,
          topics: {'Pitching', 'Negotiation'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeCourseLogo,
            title: 'Fundraising 101 for Founders',
            rating: 4.4,
            durationDays: 12,
            students: 6200,
            price: 39.99,
            originalPrice: 74.99,
          ),
          level: CourseLevel.intermediate,
          language: 'Hindi',
          topics: {'Fundraising', 'Pitching'},
        ),
      ],
    ),
    CategoryIds.personalFinance: CatalogListing(
      title: 'Personal Finance',
      filters: ['Budgeting', 'Saving', 'Investing', 'Credit', 'Retirement'],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeFeatured2,
            title: 'Budgeting Basics | Take Control of Money',
            rating: 4.7,
            durationDays: 8,
            students: 35200,
            price: 19.99,
            originalPrice: 34.99,
          ),
          level: CourseLevel.beginner,
          topics: {'Budgeting', 'Saving'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeCourseLogo,
            title: 'Investing for Beginners Crash-Course',
            rating: 4.6,
            durationDays: 12,
            students: 28700,
            price: 34.99,
            originalPrice: 49.99,
          ),
          level: CourseLevel.beginner,
          language: 'Hindi',
          topics: {'Investing', 'Retirement'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeRecommended1,
            title: 'Build Your Emergency Fund and Pay Off Debt',
            rating: 4.5,
            durationDays: 10,
            students: 11400,
            price: 24.99,
            originalPrice: 39.99,
          ),
          level: CourseLevel.beginner,
          topics: {'Saving', 'Credit'},
        ),
      ],
    ),
    CategoryIds.worldLanguages: CatalogListing(
      title: 'World Languages',
      filters: ['German', 'Italian', 'Mandarin', 'Arabic', 'Hindi'],
      courses: [
        CatalogEntry(
          Course(
            imageAsset: AppAssets.allInstructorsPreview2,
            title: 'German for Beginners | A1 Crash-Course',
            rating: 4.7,
            durationDays: 24,
            students: 20900,
            price: 39.99,
            originalPrice: 59.99,
          ),
          level: CourseLevel.beginner,
          topics: {'German'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeRecommended1,
            title: 'Conversational Mandarin Basics',
            rating: 4.6,
            durationDays: 28,
            students: 17100,
            price: 44.99,
            originalPrice: 79.99,
          ),
          level: CourseLevel.beginner,
          topics: {'Mandarin'},
        ),
        CatalogEntry(
          Course(
            imageAsset: AppAssets.homeFeatured2,
            title: 'Learn Italian with Everyday Phrases',
            rating: 4.5,
            durationDays: 15,
            students: 12600,
            price: 29.99,
            originalPrice: 49.99,
          ),
          level: CourseLevel.beginner,
          language: 'Spanish',
          topics: {'Italian'},
        ),
      ],
    ),
  };
}

// One category's data as written above; toListing adds the category to each
// course's facts.
class CatalogListing {
  const CatalogListing({
    required this.title,
    required this.filters,
    required this.courses,
  });

  final String title;
  final List<String> filters;
  final List<CatalogEntry> courses;

  CategoryListing toListing(String categoryId) => CategoryListing(
    title: title,
    filters: filters,
    courses: [for (final entry in courses) entry.course],
    facts: {
      for (final entry in courses)
        entry.course.favoriteKey: CourseFacts(
          categoryId: categoryId,
          level: entry.level,
          language: entry.language,
          topics: entry.topics,
        ),
    },
  );
}

// A course card with its level, teaching language and the listing's chips it
// belongs to.
class CatalogEntry {
  const CatalogEntry(
    this.course, {
    required this.level,
    required this.topics,
    this.language = 'English',
  });

  final Course course;
  final CourseLevel level;
  final String language;
  final Set<String> topics;
}
