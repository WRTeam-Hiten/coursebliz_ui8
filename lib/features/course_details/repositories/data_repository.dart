// ────────────────────────────────────────────────────────────────
// CourseDetailsRepository
// Dummy Course Details data. The first course is the content Figma draws;
// the others (Home's Recommended courses and Explore's Art & Design courses)
// keep its shape with their own text and numbers. Swapping in a real API only
// changes this file — the method keeps returning the same model.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/course_ids.dart';
import '../../home/models/home_course.dart';
import '../../home/models/home_instructor.dart';
import '../models/course_details.dart';
import '../models/course_details_chapter.dart';
import '../models/course_details_rating_bar.dart';
import '../models/course_details_review.dart';

class CourseDetailsRepository {
  const CourseDetailsRepository();

  // The details every course without its own entry below is built on, and the
  // ones shown when the screen is opened without a course.
  static const String _defaultCourseId = CourseIds.advanceUxDesign;

  // A course with its own entry gets it; any other (the Featured and course
  // list cards a user can still buy) gets the default content under its own
  // image, title, rating and prices, so it stays the course that was tapped.
  CourseDetails getCourseDetails(HomeCourse? course) {
    final known = _courses[course?.id];
    if (known != null) return known;

    final fallback = _courses[_defaultCourseId]!;
    return course == null ? fallback : fallback.forCourse(course);
  }

  static const HomeInstructor _markKevinson = HomeInstructor(
    imageAsset: AssetsConstants.homeInstructor1,
    name: 'Mark Kevinson',
    role: 'Data Analytics and Cyber Security Head IBM and Google',
    rating: 4.5,
    courses: 18,
    students: 3000,
  );

  static const HomeInstructor _smithJohnsen = HomeInstructor(
    imageAsset: AssetsConstants.homeInstructor2,
    name: 'Dr. Smith Johnsen',
    role: 'Bio Tech & Mechanical Engineer | Oxford University',
    rating: 4.5,
    courses: 18,
    students: 3000,
  );

  // The Requirements tab; Figma draws only the Outcomes one, so every course
  // shares this list.
  static const List<String> _requirements = [
    'A computer or laptop with an internet connection',
    'No prior design experience is needed, we start from the basics',
    'A free Figma account to follow along with the lessons',
    'Curiosity and 30 minutes a day to practise what you learn',
  ];

  static const Map<String, CourseDetails> _courses = {
    CourseIds.advanceUxDesign: CourseDetails(
      imageAsset: AssetsConstants.homeRecommended1,
      title: 'Advance Figma UI/UX Course | Design Engineering and Psychology',
      rating: 4.5,
      ratingsCount: 1200,
      price: 39.99,
      originalPrice: 60.99,
      description:
          'The Ultimate Course for Figma Advance understanding of Designers '
          'to understand the core design engineering and phycology '
          'fundamentals\n\n'
          'This Course brings you lots of advance skils tip tricks and '
          'master stroke',
      category: 'UI/UX Design',
      milestones: 6,
      lectures: 25,
      level: 'Advance',
      instructor: _markKevinson,
      durationHours: 45,
      chapters: [
        CourseDetailsChapter(
          title: 'Introduction to Haptics',
          lectures: 12,
          assessments: 3,
          isLocked: false,
        ),
        CourseDetailsChapter(
          title: 'Motion Effects',
          lectures: 12,
          assessments: 3,
          isLocked: true,
        ),
        CourseDetailsChapter(
          title: 'User Behavior Science',
          lectures: 12,
          assessments: 3,
          isLocked: true,
        ),
        CourseDetailsChapter(
          title: 'The Tech Behind the scenee',
          lectures: 12,
          assessments: 3,
          isLocked: true,
        ),
      ],
      certificateTitle: 'Advance UI/UX Figma Designer',
      requirements: _requirements,
      outcomes: [
        'Advance UI/UX Skills',
        'Master Thinks like Tech behind the scene',
        'Engineering Behind Tech Moves',
      ],
      reviewsCount: 1256,
      ratingBars: [
        CourseDetailsRatingBar(stars: 5, percent: 90, fill: 0.9),
        CourseDetailsRatingBar(stars: 4, percent: 70, fill: 0.78),
        CourseDetailsRatingBar(stars: 3, percent: 34, fill: 0.3),
        CourseDetailsRatingBar(stars: 2, percent: 52, fill: 0.59),
        CourseDetailsRatingBar(stars: 1, percent: 47, fill: 0.47),
      ],
      reviews: [
        CourseDetailsReview(
          reviewerName: 'Smith Johnson',
          avatarAsset: AssetsConstants.courseDetailsReviewer,
          daysAgo: 9,
          rating: 4,
          comment: "Such a great course I've attended ever",
        ),
        CourseDetailsReview(
          reviewerName: 'Henna Garfield',
          avatarAsset: AssetsConstants.ratingsReviewsReviewer2,
          daysAgo: 12,
          rating: 3,
          comment:
              'The Ultimate Course for Figma Advance understanding of '
              'Designers to understand the core design engineering and '
              'phycology fundamentals\n\n'
              'This Course brings you lots of advance skils tip tricks and '
              'master stroke',
        ),
        CourseDetailsReview(
          reviewerName: 'Neena Maximoff',
          avatarAsset: AssetsConstants.ratingsReviewsReviewer3,
          daysAgo: 30,
          rating: 4,
          comment: 'Nice Course to learn figma',
        ),
      ],
    ),
    CourseIds.graphicsAssetsDesign: CourseDetails(
      imageAsset: AssetsConstants.homeRecommended2,
      title: 'Basic Of Graphics and Assets Design | Visual Design Foundations',
      rating: 4.3,
      ratingsCount: 980,
      price: 39.99,
      originalPrice: 60.99,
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
        CourseDetailsRatingBar(stars: 5, percent: 78, fill: 0.78),
        CourseDetailsRatingBar(stars: 4, percent: 12, fill: 0.12),
        CourseDetailsRatingBar(stars: 3, percent: 6, fill: 0.06),
        CourseDetailsRatingBar(stars: 2, percent: 3, fill: 0.03),
        CourseDetailsRatingBar(stars: 1, percent: 1, fill: 0.01),
      ],
      reviews: [
        CourseDetailsReview(
          reviewerName: 'Sophia Turner',
          avatarAsset: AssetsConstants.courseDetailsReviewer,
          daysAgo: 4,
          rating: 5,
          comment: 'Perfect for beginners, very easy to follow',
        ),
        CourseDetailsReview(
          reviewerName: 'Liam Harris',
          avatarAsset: AssetsConstants.courseDetailsReviewer,
          daysAgo: 11,
          rating: 4,
          comment: 'The asset exercises were my favorite part',
        ),
        CourseDetailsReview(
          reviewerName: 'Olivia Reed',
          avatarAsset: AssetsConstants.courseDetailsReviewer,
          daysAgo: 18,
          rating: 4,
          comment: 'Good pace and helpful examples',
        ),
      ],
    ),
    CourseIds.productDesignBasics: CourseDetails(
      imageAsset: AssetsConstants.homeRecommended3,
      title: 'Product Design Basics | From Idea to Interface',
      rating: 4.6,
      ratingsCount: 2300,
      price: 39.99,
      originalPrice: 60.99,
      description:
          'Learn how products are shaped, from the first idea and user '
          'research to wireframes and a polished interface\n\n'
          'This Course gives you a repeatable process you can apply to any '
          'product you build',
      category: 'Product Design',
      milestones: 8,
      lectures: 40,
      level: 'Intermediate',
      instructor: _markKevinson,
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
        CourseDetailsRatingBar(stars: 5, percent: 84, fill: 0.84),
        CourseDetailsRatingBar(stars: 4, percent: 10, fill: 0.1),
        CourseDetailsRatingBar(stars: 3, percent: 4, fill: 0.04),
        CourseDetailsRatingBar(stars: 2, percent: 1, fill: 0.01),
        CourseDetailsRatingBar(stars: 1, percent: 1, fill: 0.01),
      ],
      reviews: [
        CourseDetailsReview(
          reviewerName: 'Noah Bennett',
          avatarAsset: AssetsConstants.courseDetailsReviewer,
          daysAgo: 6,
          rating: 5,
          comment: 'Finally a course that connects research to design',
        ),
        CourseDetailsReview(
          reviewerName: 'Ava Mitchell',
          avatarAsset: AssetsConstants.courseDetailsReviewer,
          daysAgo: 13,
          rating: 5,
          comment: 'The prototyping chapter was excellent',
        ),
        CourseDetailsReview(
          reviewerName: 'Ethan Walker',
          avatarAsset: AssetsConstants.courseDetailsReviewer,
          daysAgo: 25,
          rating: 4,
          comment: 'Worth it for the handoff tips alone',
        ),
      ],
    ),
    CourseIds.advanceGraphicDesign: CourseDetails(
      imageAsset: AssetsConstants.homeFeatured3,
      title: 'Advance Graphic Design Crash Course | Branding and Layout',
      rating: 4.4,
      ratingsCount: 1500,
      price: 39.99,
      originalPrice: 60.99,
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
        CourseDetailsRatingBar(stars: 5, percent: 80, fill: 0.8),
        CourseDetailsRatingBar(stars: 4, percent: 11, fill: 0.11),
        CourseDetailsRatingBar(stars: 3, percent: 5, fill: 0.05),
        CourseDetailsRatingBar(stars: 2, percent: 3, fill: 0.03),
        CourseDetailsRatingBar(stars: 1, percent: 1, fill: 0.01),
      ],
      reviews: [
        CourseDetailsReview(
          reviewerName: 'Isabella Young',
          avatarAsset: AssetsConstants.courseDetailsReviewer,
          daysAgo: 3,
          rating: 5,
          comment: 'The branding chapter changed how I work',
        ),
        CourseDetailsReview(
          reviewerName: 'James Cooper',
          avatarAsset: AssetsConstants.courseDetailsReviewer,
          daysAgo: 10,
          rating: 4,
          comment: 'Dense but very rewarding',
        ),
        CourseDetailsReview(
          reviewerName: 'Mia Foster',
          avatarAsset: AssetsConstants.courseDetailsReviewer,
          daysAgo: 19,
          rating: 4,
          comment: 'Great layout and grid lessons',
        ),
      ],
    ),
    CourseIds.basicIllustrationsDesign: CourseDetails(
      imageAsset: AssetsConstants.homeCourseIllustrations,
      title: 'Basic of Illustrations Design | From Sketch to Digital Art',
      rating: 4.5,
      ratingsCount: 1800,
      price: 39.99,
      originalPrice: 60.99,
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
        CourseDetailsRatingBar(stars: 5, percent: 82, fill: 0.82),
        CourseDetailsRatingBar(stars: 4, percent: 11, fill: 0.11),
        CourseDetailsRatingBar(stars: 3, percent: 4, fill: 0.04),
        CourseDetailsRatingBar(stars: 2, percent: 2, fill: 0.02),
        CourseDetailsRatingBar(stars: 1, percent: 1, fill: 0.01),
      ],
      reviews: [
        CourseDetailsReview(
          reviewerName: 'Chloe Anderson',
          avatarAsset: AssetsConstants.courseDetailsReviewer,
          daysAgo: 5,
          rating: 5,
          comment: 'I finally drew something I am proud to post',
        ),
        CourseDetailsReview(
          reviewerName: 'Daniel Brooks',
          avatarAsset: AssetsConstants.ratingsReviewsReviewer2,
          daysAgo: 14,
          rating: 4,
          comment: 'The character chapter was my favorite',
        ),
        CourseDetailsReview(
          reviewerName: 'Grace Hall',
          avatarAsset: AssetsConstants.ratingsReviewsReviewer3,
          daysAgo: 27,
          rating: 4,
          comment: 'Clear steps and lovely examples',
        ),
      ],
    ),
    CourseIds.basicFigmaDesign: CourseDetails(
      imageAsset: AssetsConstants.homeCourseFigma,
      title: 'Basic of Figma Design | Interface Design for Beginners',
      rating: 4.5,
      ratingsCount: 2100,
      price: 39.99,
      originalPrice: 60.99,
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
        CourseDetailsRatingBar(stars: 5, percent: 85, fill: 0.85),
        CourseDetailsRatingBar(stars: 4, percent: 9, fill: 0.09),
        CourseDetailsRatingBar(stars: 3, percent: 3, fill: 0.03),
        CourseDetailsRatingBar(stars: 2, percent: 2, fill: 0.02),
        CourseDetailsRatingBar(stars: 1, percent: 1, fill: 0.01),
      ],
      reviews: [
        CourseDetailsReview(
          reviewerName: 'Lucas Perez',
          avatarAsset: AssetsConstants.courseDetailsReviewer,
          daysAgo: 2,
          rating: 5,
          comment: 'Auto layout finally makes sense to me',
        ),
        CourseDetailsReview(
          reviewerName: 'Emily Clarke',
          avatarAsset: AssetsConstants.ratingsReviewsReviewer2,
          daysAgo: 9,
          rating: 5,
          comment: 'Building one app through the course kept it fun',
        ),
        CourseDetailsReview(
          reviewerName: 'Omar Haddad',
          avatarAsset: AssetsConstants.ratingsReviewsReviewer3,
          daysAgo: 21,
          rating: 4,
          comment: 'Great start before moving to the advance course',
        ),
      ],
    ),
    CourseIds.basicLogoDesign: CourseDetails(
      imageAsset: AssetsConstants.homeCourseLogo,
      title: 'Basic of Logo Design | Brand Marks That Last',
      rating: 4.5,
      ratingsCount: 1300,
      price: 39.99,
      originalPrice: 60.99,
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
          assessments: 1,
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
        CourseDetailsRatingBar(stars: 5, percent: 79, fill: 0.79),
        CourseDetailsRatingBar(stars: 4, percent: 13, fill: 0.13),
        CourseDetailsRatingBar(stars: 3, percent: 5, fill: 0.05),
        CourseDetailsRatingBar(stars: 2, percent: 2, fill: 0.02),
        CourseDetailsRatingBar(stars: 1, percent: 1, fill: 0.01),
      ],
      reviews: [
        CourseDetailsReview(
          reviewerName: 'Hannah Wright',
          avatarAsset: AssetsConstants.courseDetailsReviewer,
          daysAgo: 7,
          rating: 5,
          comment: 'Designed my first real logo in a weekend',
        ),
        CourseDetailsReview(
          reviewerName: 'Ryan Scott',
          avatarAsset: AssetsConstants.ratingsReviewsReviewer2,
          daysAgo: 16,
          rating: 4,
          comment: 'The sketching to vector chapter was very practical',
        ),
        CourseDetailsReview(
          reviewerName: 'Zara Khan',
          avatarAsset: AssetsConstants.ratingsReviewsReviewer3,
          daysAgo: 24,
          rating: 4,
          comment: 'Short, clear and easy to follow',
        ),
      ],
    ),
  };
}
