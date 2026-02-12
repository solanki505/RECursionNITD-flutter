class ApiRoutes {
  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'http://localhost:8000',
  );

  // ==================== Authentication Routes ====================

  /// POST - Obtain JWT access and refresh tokens
  /// Body: { "username": "string", "password": "string" }
  /// Returns: { "access": "token", "refresh": "token" }
  static const String login = '/api/token/';

  /// POST - Refresh JWT access token
  /// Body: { "refresh": "refresh_token" }
  /// Returns: { "access": "new_access_token" }
  static const String refreshToken = '/api/token/refresh/';

  /// POST - Authenticate with Google OAuth
  /// Body: { "token": "google_oauth_access_token" }
  /// Returns: JWT tokens and user data
  static const String loginWithGoogle = '/api/token/google/';

  // ==================== Home API Routes ====================

  /// GET - Get homepage data
  /// Returns: user profile (if authenticated), upcoming events, stats
  static const String home = '/api/';

  // ==================== User Routes ====================

  /// POST - Register new user
  /// Body: { "username": "string", "email": "string", "password": "string", "password2": "string" }
  static const String registerUser = '/api/users/register/';

  /// GET - List all user profiles
  static const String listUsers = '/api/users/';

  /// GET - Search users by name
  /// Query params: ?query=search_term
  static const String searchUsers = '/api/users/search';

  /// GET - Check username availability
  /// Query params: ?username=desired_username
  /// Returns: { "exists": 0 } (available) or { "exists": 1 } (taken)
  static const String checkUsername = '/api/users/username-check';

  /// GET - Check email availability
  /// Query params: ?email=email@example.com
  /// Returns: { "exists": 0 } (available) or { "exists": 1 } (registered)
  static const String checkEmail = '/api/users/email-check';

  /// POST - Get user roles (requires authentication)
  static const String getUserRoles = '/api/users/roles';

  /// POST - Request password reset email
  /// Body: { "email": "user@example.com" }
  static const String requestPasswordReset = '/api/users/password-reset/';

  /// POST - Confirm password reset
  /// Body: { "uidb64": "string", "token": "string", "password": "string" }
  static const String confirmPasswordReset =
      '/api/users/password-reset-confirm/';

  /// GET - Activate user account
  /// Path params: /api/users/activate/:uidb64/:token/
  static String activateAccount(String uidb64, String token) {
    return '/api/users/activate/$uidb64/$token/';
  }

  /// GET - Get user profile by username
  /// Path params: /api/users/:username/
  static String getUserProfile(String username) {
    return '/api/users/$username/';
  }

  /// PATCH - Update user profile (requires authentication)
  /// Path params: /api/users/:username/
  /// Body: { "name": "string", "bio": "string", "branch": "string", etc. }
  static String updateUserProfile(String username) {
    return '/api/users/$username/';
  }

  // ==================== Events Routes ====================

  /// GET - List all events
  /// Supports filtering, searching, and ordering
  /// Query params: ?search=term&ordering=-start_time
  static const String listEvents = '/api/events/';

  /// POST - Create new event (requires authentication)
  /// Body: { "title": "string", "description": "string", "venue": "string",
  ///         "start_time": "ISO8601", "end_time": "ISO8601", "event_type": "string" }
  static const String createEvent = '/api/events/';

  /// GET - Get event details
  /// Path params: /api/events/:event_id/
  static String getEventDetails(int eventId) {
    return '/api/events/$eventId/';
  }

  /// PATCH - Update event (requires authentication)
  /// Path params: /api/events/:event_id/
  static String updateEvent(int eventId) {
    return '/api/events/$eventId/';
  }

  /// DELETE - Delete event (requires authentication)
  /// Path params: /api/events/:event_id/
  static String deleteEvent(int eventId) {
    return '/api/events/$eventId/';
  }

  // ==================== Interview Experiences Routes ====================

  /// GET - List interview experiences (requires authentication)
  /// Students see only their own and approved experiences
  /// Query params: ?search=company&ordering=-updated_at
  static const String listExperiences = '/api/experiences/';

  /// POST - Create new interview experience (requires authentication)
  /// Body: { "company": "string", "year": int, "role": "string",
  ///         "total_Compensation": int, "experience_content": "markdown" }
  static const String createExperience = '/api/experiences/';

  /// GET - Get experience details
  /// Path params: /api/experiences/:experience_id/
  static String getExperienceDetails(int experienceId) {
    return '/api/experiences/$experienceId/';
  }

  /// PATCH - Update experience (requires authentication)
  /// Path params: /api/experiences/:experience_id/
  static String updateExperience(int experienceId) {
    return '/api/experiences/$experienceId/';
  }

  /// POST - Create revision/review for experience
  /// Path params: /api/experiences/:exp_id/revisions/:review_code/
  /// Body: { "comments": "string", "status": "string" }
  static String createRevision(int experienceId, String reviewCode) {
    return '/api/experiences/$experienceId/revisions/$reviewCode/';
  }

  /// GET - List all revisions
  static const String listRevisions = '/api/experiences/revisions/';

  /// GET - Get revision details
  /// Path params: /api/experiences/revisions/:revision_id/
  static String getRevisionDetails(int revisionId) {
    return '/api/experiences/revisions/$revisionId/';
  }

  /// PATCH - Update revision
  /// Path params: /api/experiences/revisions/:revision_id/
  static String updateRevision(int revisionId) {
    return '/api/experiences/revisions/$revisionId/';
  }

  // ==================== Team Routes ====================

  /// GET - List team members
  /// Supports filtering, searching, and ordering
  /// Query params: ?search=developer&ordering=-batch_year
  static const String listTeamMembers = '/api/team/';

  /// POST - Create team member (requires authentication)
  /// Body: { "name": "string", "designation": "string", "branch": "string", "batch_year": int }
  static const String createTeamMember = '/api/team/';

  /// GET - Get alumni by year
  /// Query params: ?year=2023 (optional)
  static const String getAlumni = '/api/team/alumni/';

  // ==================== Getting Started Routes ====================

  /// GET - List all topics/levels for getting started content
  static const String listGettingStartedContents =
      '/api/getting_started/contents/';

  /// GET - Get subtopic details
  /// Path params: /api/getting_started/:subtopic_id/
  static String getSubtopicDetails(int subtopicId) {
    return '/api/getting_started/$subtopicId/';
  }

  /// PATCH - Update subtopic content
  /// Path params: /api/getting_started/:subtopic_id/
  /// Body: { "content": "markdown string" }
  static String updateSubtopic(int subtopicId) {
    return '/api/getting_started/$subtopicId/';
  }

  // ==================== Helper Methods ====================

  /// Get full URL by combining base URL with endpoint
  static String getFullUrl(String endpoint) {
    return '$baseUrl$endpoint';
  }

  /// Build URL with query parameters
  static String buildUrlWithParams(
    String endpoint,
    Map<String, dynamic> params,
  ) {
    if (params.isEmpty) return endpoint;

    final queryString = params.entries
        .where((e) => e.value != null)
        .map((e) => '${e.key}=${Uri.encodeComponent(e.value.toString())}')
        .join('&');

    return queryString.isEmpty ? endpoint : '$endpoint?$queryString';
  }

  /// Build full URL with query parameters
  static String getFullUrlWithParams(
    String endpoint,
    Map<String, dynamic> params,
  ) {
    return getFullUrl(buildUrlWithParams(endpoint, params));
  }
}

// ==================== Common Query Parameters ====================

/// Common query parameters for list endpoints
class QueryParams {
  /// Search query parameter
  static const String search = 'search';

  /// Ordering parameter (use '-' prefix for descending)
  static const String ordering = 'ordering';

  /// Year filter parameter
  static const String year = 'year';

  /// Username query parameter
  static const String username = 'username';

  /// Email query parameter
  static const String email = 'email';

  /// Query parameter for search
  static const String query = 'query';
}

// ==================== Event Ordering Options ====================

/// Ordering options for events
class EventOrdering {
  static const String startTimeAsc = 'start_time';
  static const String startTimeDesc = '-start_time';
  static const String endTimeAsc = 'end_time';
  static const String endTimeDesc = '-end_time';
  static const String updatedAtAsc = 'updated_at';
  static const String updatedAtDesc = '-updated_at';
  static const String durationAsc = 'duration';
  static const String durationDesc = '-duration';
}

// ==================== Experience Ordering Options ====================

/// Ordering options for interview experiences
class ExperienceOrdering {
  static const String updatedAtAsc = 'updated_at';
  static const String updatedAtDesc = '-updated_at';
  static const String compensationAsc = 'total_Compensation';
  static const String compensationDesc = '-total_Compensation';
  static const String yearAsc = 'year';
  static const String yearDesc = '-year';
}

// ==================== Team Ordering Options ====================

/// Ordering options for team members
class TeamOrdering {
  static const String batchYearAsc = 'batch_year';
  static const String batchYearDesc = '-batch_year';
  static const String nameAsc = 'name';
  static const String nameDesc = '-name';
  static const String designationAsc = 'designation';
  static const String designationDesc = '-designation';
  static const String branchAsc = 'branch';
  static const String branchDesc = '-branch';
}

// ==================== Review Codes ====================

/// Review action codes for interview experiences
class ReviewCodes {
  static const String approve = 'approve';
  static const String reject = 'reject';
  static const String requestChanges = 'request_changes';
}
