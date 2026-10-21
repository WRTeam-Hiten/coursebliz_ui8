// ────────────────────────────────────────────────────────────────
// CourseDetailsData
// The demo Course Details content CourseDetailsRepository serves, by course id
// (CourseIds). The first course is the content Figma draws; the others (Home's
// Recommended courses and the Art & Design listing's courses) keep its shape
// with their own text and numbers.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/course_ids.dart';
import 'package:foxora/core/data/models/course_details.dart';
import 'package:foxora/core/data/models/course_details_chapter.dart';
import 'package:foxora/core/data/models/instructor.dart';
import 'package:foxora/core/data/models/rating_bar.dart';
import 'package:foxora/core/data/models/review.dart';

abstract final class CourseDetailsData {
  /// The course whose details every course without its own entry is built on,
  /// and the ones shown when Course Details is opened without a course.
  static const String defaultCourseId = CourseIds.advanceUxDesign;

  static const Instructor _markKevinson = Instructor(
    imageAsset: AppAssets.homeInstructor1,
    name: 'Mark Kevinson',
    role: 'Data Analytics and Cyber Security Head IBM and Google',
    rating: 4.7,
    courses: 18,
    students: 3240,
  );

  static const Instructor _smithJohnsen = Instructor(
    imageAsset: AppAssets.homeInstructor2,
    name: 'Dr. Smith Johnsen',
    role: 'Bio Tech & Mechanical Engineer | Oxford University',
    rating: 4.5,
    courses: 11,
    students: 1870,
  );

  static const Instructor _danielOkafor = Instructor(
    imageAsset: AppAssets.homeInstructor2,
    name: 'Daniel Okafor',
    role: 'Senior Product Designer | Design Mentor at Adobe',
    rating: 4.8,
    courses: 7,
    students: 2615,
  );

  // The Requirements tab; Figma draws only the Outcomes one, so every course
  // shares this list.
  static const List<String> _requirements = [
    'A computer or laptop with an internet connection',
    'No prior design experience is needed, we start from the basics',
    'A free Figma account to follow along with the lessons',
    'Curiosity and 30 minutes a day to practise what you learn',
  ];

  /// Each course's details, by course id.
  static const Map<String, CourseDetails> courses = {
    CourseIds.advanceUxDesign: CourseDetails(
      imageAsset: AppAssets.homeRecommended1,
      title: 'Advance Figma UI/UX Course | Design Engineering and Psychology',
      rating: 4.6,
      ratingsCount: 1720,
      price: 49.99,
      originalPrice: 89.99,
      description:
          'The ultimate course for designers who want an advanced '
          'understanding of Figma, core design engineering and the '
          'psychology of interfaces\n\n'
          'This Course brings you lots of advanced skills, tips, tricks and '
          'master strokes',
      category: 'UI/UX Design',
      milestones: 6,
      lectures: 30,
      level: 'Advance',
      instructor: _markKevinson,
      durationHours: 45,
      chapters: [
        CourseDetailsChapter(
          title: 'Introduction to Haptics',
          lectures: 8,
          assessments: 2,
          isLocked: false,
        ),
        CourseDetailsChapter(
          title: 'Motion Effects',
          lectures: 6,
          assessments: 2,
          isLocked: true,
        ),
        CourseDetailsChapter(
          title: 'User Behavior Science',
          lectures: 9,
          assessments: 3,
          isLocked: true,
        ),
        CourseDetailsChapter(
          title: 'The Tech Behind the Scenes',
          lectures: 7,
          assessments: 2,
          isLocked: true,
        ),
      ],
      certificateTitle: 'Advance UI/UX Figma Designer',
      requirements: _requirements,
      outcomes: [
        'Advance UI/UX Skills',
        'Think Like the Tech Behind the Scenes',
        'Engineering Behind Tech Moves',
      ],
      reviewsCount: 1256,
      ratingBars: [
        RatingBar(stars: 5, percent: 74, fill: 0.74),
        RatingBar(stars: 4, percent: 17, fill: 0.17),
        RatingBar(stars: 3, percent: 5, fill: 0.05),
        RatingBar(stars: 2, percent: 3, fill: 0.03),
        RatingBar(stars: 1, percent: 1, fill: 0.01),
      ],
      reviews: [
        Review(
          reviewerName: 'Kevin Morales',
          avatarAsset: AppAssets.courseDetailsReviewer,
          daysAgo: 9,
          rating: 4,
          comment: "Such a great course I've attended ever",
        ),
        Review(
          reviewerName: 'Henna Garfield',
          avatarAsset: AppAssets.ratingsReviewsReviewer2,
          daysAgo: 12,
          rating: 3,
          comment:
              'Loved the chapter on user behavior. The motion lessons were '
              'a little fast for me, but the examples helped a lot',
        ),
        Review(
          reviewerName: 'Neena Maximoff',
          avatarAsset: AppAssets.ratingsReviewsReviewer3,
          daysAgo: 30,
          rating: 4,
          comment: 'Nice course to learn Figma from scratch',
        ),
      ],
    ),
    CourseIds.graphicsAssetsDesign: CourseDetails(
      imageAsset: AppAssets.homeRecommended2,
      title: 'Basic Of Graphics and Assets Design | Visual Design Foundations',
      rating: 4.3,
      ratingsCount: 980,
      price: 24.99,
      originalPrice: 44.99,
      description:
          'A friendly start to graphics and asset design, from color, type '
          'and layout basics to building reusable visual assets for any '
          'project\n\n'
          'This Course walks you through simple exercises that turn '
          'fundamentals into portfolio pieces',
      category: 'Graphic Design',
      milestones: 5,
      lectures: 32,
      level: 'Beginner',
      instructor: _smithJohnsen,
      durationHours: 32,
      chapters: [
        CourseDetailsChapter(
          title: 'Color and Typography Basics',
          lectures: 10,
          assessments: 2,
          isLocked: false,
        ),
        CourseDetailsChapter(
          title: 'Layout and Composition',
          lectures: 11,
          assessments: 2,
          isLocked: true,
        ),
        CourseDetailsChapter(
          title: 'Building Reusable Assets',
          lectures: 11,
          assessments: 3,
          isLocked: true,
        ),
      ],
      certificateTitle: 'Graphics and Assets Designer',
      requirements: _requirements,
      outcomes: [
        'Core Graphic Design Skills',
        'Create Reusable Visual Assets',
        'Layouts That Look Professional',
      ],
      reviewsCount: 842,
      ratingBars: [
        RatingBar(stars: 5, percent: 55, fill: 0.55),
        RatingBar(stars: 4, percent: 27, fill: 0.27),
        RatingBar(stars: 3, percent: 12, fill: 0.12),
        RatingBar(stars: 2, percent: 4, fill: 0.04),
        RatingBar(stars: 1, percent: 2, fill: 0.02),
      ],
      reviews: [
        Review(
          reviewerName: 'Sophia Turner',
          avatarAsset: AppAssets.ratingsReviewsReviewer2,
          daysAgo: 4,
          rating: 5,
          comment: 'Perfect for beginners, very easy to follow',
        ),
        Review(
          reviewerName: 'Liam Harris',
          avatarAsset: AppAssets.courseDetailsReviewer,
          daysAgo: 11,
          rating: 4,
          comment: 'The asset exercises were my favorite part',
        ),
        Review(
          reviewerName: 'Olivia Reed',
          avatarAsset: AppAssets.ratingsReviewsReviewer3,
          daysAgo: 18,
          rating: 3,
          comment: 'Good pace, though I wanted more exercises',
        ),
      ],
    ),
    CourseIds.productDesignBasics: CourseDetails(
      imageAsset: AppAssets.homeRecommended3,
      title: 'Product Design Basics | From Idea to Interface',
      rating: 4.7,
      ratingsCount: 2300,
      price: 54.99,
      originalPrice: 94.99,
      description:
          'Learn how products are shaped, from the first idea and user '
          'research to wireframes and a polished interface\n\n'
          'This Course gives you a repeatable process you can apply to any '
          'product you build',
      category: 'Product Design',
      milestones: 8,
      lectures: 40,
      level: 'Intermediate',
      instructor: _danielOkafor,
      durationHours: 28,
      chapters: [
        CourseDetailsChapter(
          title: 'Thinking Like a Product Designer',
          lectures: 8,
          assessments: 2,
          isLocked: false,
        ),
        CourseDetailsChapter(
          title: 'User Research Essentials',
          lectures: 9,
          assessments: 2,
          isLocked: true,
        ),
        CourseDetailsChapter(
          title: 'Wireframes and Flows',
          lectures: 8,
          assessments: 3,
          isLocked: true,
        ),
        CourseDetailsChapter(
          title: 'Visual Design and Prototyping',
          lectures: 9,
          assessments: 3,
          isLocked: true,
        ),
        CourseDetailsChapter(
          title: 'Handoff and Launch',
          lectures: 6,
          assessments: 2,
          isLocked: true,
        ),
      ],
      certificateTitle: 'Product Design Specialist',
      requirements: _requirements,
      outcomes: [
        'Product Thinking and Strategy',
        'Research Backed Design Decisions',
        'Ship Interfaces With Confidence',
      ],
      reviewsCount: 1034,
      ratingBars: [
        RatingBar(stars: 5, percent: 84, fill: 0.84),
        RatingBar(stars: 4, percent: 10, fill: 0.1),
        RatingBar(stars: 3, percent: 4, fill: 0.04),
        RatingBar(stars: 2, percent: 1, fill: 0.01),
        RatingBar(stars: 1, percent: 1, fill: 0.01),
      ],
      reviews: [
        Review(
          reviewerName: 'Noah Bennett',
          avatarAsset: AppAssets.courseDetailsReviewer,
          daysAgo: 6,
          rating: 5,
          comment: 'Finally a course that connects research to design',
        ),
        Review(
          reviewerName: 'Ava Mitchell',
          avatarAsset: AppAssets.ratingsReviewsReviewer2,
          daysAgo: 13,
          rating: 5,
          comment: 'The prototyping chapter was excellent',
        ),
        Review(
          reviewerName: 'Priya Nair',
          avatarAsset: AppAssets.ratingsReviewsReviewer3,
          daysAgo: 25,
          rating: 4,
          comment: 'Worth it for the handoff tips alone',
        ),
      ],
    ),
    CourseIds.advanceGraphicDesign: CourseDetails(
      imageAsset: AppAssets.homeFeatured3,
      title: 'Advance Graphic Design Crash Course | Branding and Layout',
      rating: 4.4,
      ratingsCount: 1500,
      price: 59.99,
      originalPrice: 109.99,
      description:
          'Take your graphic design further with branding systems, advanced '
          'layout and professional presentation\n\n'
          'This Course packs the tricks and workflows studios use every day '
          'into one crash course',
      category: 'Graphic Design',
      milestones: 7,
      lectures: 36,
      level: 'Advance',
      instructor: _smithJohnsen,
      durationHours: 38,
      chapters: [
        CourseDetailsChapter(
          title: 'Branding Systems',
          lectures: 9,
          assessments: 2,
          isLocked: false,
        ),
        CourseDetailsChapter(
          title: 'Advanced Layout Techniques',
          lectures: 10,
          assessments: 3,
          isLocked: true,
        ),
        CourseDetailsChapter(
          title: 'Print and Digital Delivery',
          lectures: 9,
          assessments: 3,
          isLocked: true,
        ),
        CourseDetailsChapter(
          title: 'Presenting to Clients',
          lectures: 8,
          assessments: 2,
          isLocked: true,
        ),
      ],
      certificateTitle: 'Advance Graphic Designer',
      requirements: _requirements,
      outcomes: [
        'Build Complete Brand Systems',
        'Advanced Layout and Grids',
        'Present Work Like a Studio',
      ],
      reviewsCount: 1102,
      ratingBars: [
        RatingBar(stars: 5, percent: 60, fill: 0.6),
        RatingBar(stars: 4, percent: 26, fill: 0.26),
        RatingBar(stars: 3, percent: 9, fill: 0.09),
        RatingBar(stars: 2, percent: 3, fill: 0.03),
        RatingBar(stars: 1, percent: 2, fill: 0.02),
      ],
      reviews: [
        Review(
          reviewerName: 'Isabella Young',
          avatarAsset: AppAssets.ratingsReviewsReviewer2,
          daysAgo: 3,
          rating: 5,
          comment: 'The branding chapter changed how I work',
        ),
        Review(
          reviewerName: 'James Cooper',
          avatarAsset: AppAssets.courseDetailsReviewer,
          daysAgo: 10,
          rating: 4,
          comment: 'Dense but very rewarding',
        ),
        Review(
          reviewerName: 'Mia Foster',
          avatarAsset: AppAssets.ratingsReviewsReviewer3,
          daysAgo: 19,
          rating: 4,
          comment: 'Great layout and grid lessons',
        ),
      ],
    ),
    CourseIds.basicIllustrationsDesign: CourseDetails(
      imageAsset: AppAssets.homeCourseIllustrations,
      title: 'Basic of Illustrations Design | From Sketch to Digital Art',
      rating: 4.5,
      ratingsCount: 1800,
      price: 34.99,
      originalPrice: 59.99,
      description:
          'Start illustrating with confidence, from the first pencil sketch '
          'to clean digital artwork with shape, color and line\n\n'
          'This Course takes you through short, guided projects so every '
          'lesson ends with a piece for your portfolio',
      category: 'Illustration',
      milestones: 5,
      lectures: 28,
      level: 'Beginner',
      instructor: _smithJohnsen,
      durationHours: 24,
      chapters: [
        CourseDetailsChapter(
          title: 'Sketching and Shapes',
          lectures: 8,
          assessments: 2,
          isLocked: false,
        ),
        CourseDetailsChapter(
          title: 'Line, Color and Texture',
          lectures: 9,
          assessments: 2,
          isLocked: true,
        ),
        CourseDetailsChapter(
          title: 'Characters and Scenes',
          lectures: 7,
          assessments: 3,
          isLocked: true,
        ),
        CourseDetailsChapter(
          title: 'Finishing Your Artwork',
          lectures: 4,
          assessments: 2,
          isLocked: true,
        ),
      ],
      certificateTitle: 'Digital Illustrator',
      requirements: _requirements,
      outcomes: [
        'Draw Confident Shapes and Lines',
        'Color Palettes That Work Together',
        'Finish Artwork Ready to Share',
      ],
      reviewsCount: 920,
      ratingBars: [
        RatingBar(stars: 5, percent: 68, fill: 0.68),
        RatingBar(stars: 4, percent: 20, fill: 0.2),
        RatingBar(stars: 3, percent: 8, fill: 0.08),
        RatingBar(stars: 2, percent: 2, fill: 0.02),
        RatingBar(stars: 1, percent: 2, fill: 0.02),
      ],
      reviews: [
        Review(
          reviewerName: 'Chloe Anderson',
          avatarAsset: AppAssets.ratingsReviewsReviewer2,
          daysAgo: 5,
          rating: 5,
          comment: 'I finally drew something I am proud to post',
        ),
        Review(
          reviewerName: 'Daniel Brooks',
          avatarAsset: AppAssets.courseDetailsReviewer,
          daysAgo: 14,
          rating: 4,
          comment: 'The character chapter was my favorite',
        ),
        Review(
          reviewerName: 'Grace Hall',
          avatarAsset: AppAssets.ratingsReviewsReviewer3,
          daysAgo: 27,
          rating: 4,
          comment: 'Clear steps and lovely examples',
        ),
      ],
    ),
    CourseIds.basicFigmaDesign: CourseDetails(
      imageAsset: AppAssets.homeCourseFigma,
      title: 'Basic of Figma Design | Interface Design for Beginners',
      rating: 4.8,
      ratingsCount: 2100,
      price: 29.99,
      originalPrice: 54.99,
      description:
          'Learn Figma from the ground up, from frames and auto layout to '
          'components and a clickable prototype\n\n'
          'This Course builds one small app screen by screen, so you pick up '
          'the tools while you design something real',
      category: 'UI/UX Design',
      milestones: 6,
      lectures: 30,
      level: 'Beginner',
      instructor: _markKevinson,
      durationHours: 18,
      chapters: [
        CourseDetailsChapter(
          title: 'Getting Around Figma',
          lectures: 7,
          assessments: 2,
          isLocked: false,
        ),
        CourseDetailsChapter(
          title: 'Frames and Auto Layout',
          lectures: 8,
          assessments: 2,
          isLocked: true,
        ),
        CourseDetailsChapter(
          title: 'Components and Styles',
          lectures: 8,
          assessments: 3,
          isLocked: true,
        ),
        CourseDetailsChapter(
          title: 'Prototyping and Sharing',
          lectures: 7,
          assessments: 2,
          isLocked: true,
        ),
      ],
      certificateTitle: 'Figma Designer',
      requirements: _requirements,
      outcomes: [
        'Design Screens Faster in Figma',
        'Build Reusable Components',
        'Share Clickable Prototypes',
      ],
      reviewsCount: 1480,
      ratingBars: [
        RatingBar(stars: 5, percent: 87, fill: 0.87),
        RatingBar(stars: 4, percent: 9, fill: 0.09),
        RatingBar(stars: 3, percent: 2, fill: 0.02),
        RatingBar(stars: 2, percent: 1, fill: 0.01),
        RatingBar(stars: 1, percent: 1, fill: 0.01),
      ],
      reviews: [
        Review(
          reviewerName: 'Lucas Perez',
          avatarAsset: AppAssets.courseDetailsReviewer,
          daysAgo: 2,
          rating: 5,
          comment: 'Auto layout finally makes sense to me',
        ),
        Review(
          reviewerName: 'Emily Clarke',
          avatarAsset: AppAssets.ratingsReviewsReviewer2,
          daysAgo: 9,
          rating: 5,
          comment: 'Building one app through the course kept it fun',
        ),
        Review(
          reviewerName: 'Amira Haddad',
          avatarAsset: AppAssets.ratingsReviewsReviewer3,
          daysAgo: 21,
          rating: 4,
          comment: 'Great start before moving to the advance course',
        ),
      ],
    ),
    CourseIds.basicLogoDesign: CourseDetails(
      imageAsset: AppAssets.homeCourseLogo,
      title: 'Basic of Logo Design | Brand Marks That Last',
      rating: 4.2,
      ratingsCount: 1300,
      price: 19.99,
      originalPrice: 39.99,
      description:
          'Design simple, memorable logos, from the first idea and shape '
          'study to a finished mark in every size\n\n'
          'This Course shows how designers test, refine and present a logo '
          'so a client can say yes',
      category: 'Brand Design',
      milestones: 4,
      lectures: 22,
      level: 'Beginner',
      instructor: _smithJohnsen,
      durationHours: 14,
      chapters: [
        CourseDetailsChapter(
          title: 'What Makes a Good Logo',
          lectures: 5,
          assessments: 2,
          isLocked: false,
        ),
        CourseDetailsChapter(
          title: 'Shapes, Type and Color',
          lectures: 7,
          assessments: 2,
          isLocked: true,
        ),
        CourseDetailsChapter(
          title: 'Sketching to Vector',
          lectures: 6,
          assessments: 2,
          isLocked: true,
        ),
        CourseDetailsChapter(
          title: 'Presenting Your Logo',
          lectures: 4,
          assessments: 2,
          isLocked: true,
        ),
      ],
      certificateTitle: 'Logo Designer',
      requirements: _requirements,
      outcomes: [
        'Design Simple Memorable Marks',
        'Pick Type and Color With Purpose',
        'Present Logos to Clients',
      ],
      reviewsCount: 760,
      ratingBars: [
        RatingBar(stars: 5, percent: 50, fill: 0.5),
        RatingBar(stars: 4, percent: 28, fill: 0.28),
        RatingBar(stars: 3, percent: 14, fill: 0.14),
        RatingBar(stars: 2, percent: 5, fill: 0.05),
        RatingBar(stars: 1, percent: 3, fill: 0.03),
      ],
      reviews: [
        Review(
          reviewerName: 'Hannah Wright',
          avatarAsset: AppAssets.ratingsReviewsReviewer2,
          daysAgo: 7,
          rating: 5,
          comment: 'Designed my first real logo in a weekend',
        ),
        Review(
          reviewerName: 'Ryan Scott',
          avatarAsset: AppAssets.courseDetailsReviewer,
          daysAgo: 16,
          rating: 4,
          comment: 'The sketching to vector chapter was very practical',
        ),
        Review(
          reviewerName: 'Zara Khan',
          avatarAsset: AppAssets.ratingsReviewsReviewer3,
          daysAgo: 24,
          rating: 3,
          comment: 'Short and clear, but I hoped for more client examples',
        ),
      ],
    ),
  };
}
