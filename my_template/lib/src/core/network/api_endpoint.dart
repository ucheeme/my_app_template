import 'package:my_template/src/core/network/app_env.dart';

/// All the endpoint used in this project are to be declared
/// in this class.
///
/// Example
///
/// static Uri authUrl =
///  Uri(scheme: 'https', host: 'oxygen.com', path: '/api/v1/auth')
class AppApiEndpoint {
  const AppApiEndpoint._();

  static const scheme = 'https';
  static String host = AppEnv.apiBaseURL;
  static const int receiveTimeout = 50000;
  static const int sendTimeout = 50000;

  static String baseUri = '$scheme://$host//';

  static Uri logoutUserUri = Uri(
    scheme: scheme,
    host: host,
    path: '/benefits/RETAGPV2/CvsProfileRestActor/V1/logoutUser',
  );

  static const signUpWithEmail = '/auth/signup-with-email';
  static const login = '/auth/login-with-email';
  static const googleAuth = '/auth/signin-with-google';
  static const resendOtp = '/auth/resend-otp';
  static const verifyOtp = '/auth/verify-otp';
  static const forgotPasswordEmail = '/auth/forgot-password';
  static const forgotPasswordOtp = '/auth/forgot-password/resend-otp';
  static const forgotPasswordVerifyOtp = '/auth/forgot-password/verify-otp';
  static const forgotPassword = '/auth/reset-password';
  static const userProfile = '/user/create-user-profile';
  static const updateProfile = '/user/update-profile';
  static const userInfo = '/user/info';
  static const addSchoolDetails = '/user/add-school-details';
  static const universities = '/school/universities';
  static const departments = '/school/departments';
  static const faculties = '/school/faculties';
  static const changePassword = '/user/change-password';
  static const deleteUserAccount = '/user/delete-account';
  static const updateNotification = '/user/update-notification';
  static const updateFcmToken = '/user/update-fcm-token';

  /// Study Group
  static const createGroup = '/study-groups/create-group';
  static const getUserGroup = '/study-groups/user-groups';
  static const searchUser = '/user/user-by-email';
  static const addMember = '/study-groups/add-member';
  static const joinGroup = '/study-groups/join-group';
  static const searchGroup = '/study-groups/groups';
  static const editGroup = '/study-groups/edit-group';
  static const changeMemberRole = '/study-groups/change-role';
  static const removeMember = '/study-groups/remove-member';
  static const leaveGroup = '/study-groups/leave-group';
  static const getGroupInfo = '/study-groups/group-info/';
  static const getMembers = '/study-groups/group-members/';
  static const sendMessage = '/study-groups/send-message';
  static const uploadFile = '/study-groups/upload-file';
  static const getMessages = '/study-groups/chats/';
  static const suggestedGroup = '/study-groups/suggested-groups';

  /// Study Buddy
  static const generateFlashcard = '/study-buddy/generate-flashcards';
  static const resentSession = '/study-buddy/recent-sessions';
  static const getStudyData = '/study-buddy/';
  static const generateSummary = '/study-buddy/generate-summary';
  static const generateSolution = '/study-buddy/generate-solution';
  static const generateQuiz = '/study-buddy/generate-quiz';
  static const saveUserPicks = '/study-buddy/quiz/store-user-picks';
  static const clearUserPicks = '/study-buddy/quiz/clear-user-picks/';

  /// Academics Dashboard
  static const getAcademicDashboard = '/academic-router/dashboard';
  static const getRecentActivity = '/recent-activity';

  /// Files
  static const getAllFiles = '/file-manager/files';
  static const addFolder = '/file-manager/add-folder';
  static const addFile = '/file-manager/add-file';
  static const getFileById = '/file-manager/file/';
  static const getFilesByFolder = '/file-manager/files/folder/';
  static const getFileDetails = '/file-manager/file-details/';
  static const getFolderDetails = '/file-manager/folder-details/';
  static const deleteFile = '/file-manager/delete-file/';
  static const deleteFolder = '/file-manager/delete-folder/';
  static const searchFiles = '/file-manager/search';
  static const renameFolder = '/file-manager/rename-folder';
  static const moveFile = '/file-manager/move-file';
  static const grantAccess = '/file-manager/grant-access';
  static const getAllUserFolder = '/file-manager/folders-by-logged-in-user';
  static const confirmFileMatch = '/file-manager/add-file/exist/confirm-file-match';
  static const confirmFileMisMatch = '/file-manager/add-file/exist/confirm-file-mismatch';

  // Rewards
  static const claimReward = '/rewards/claim';
  static const getReferrals = '/rewards/referrals';

  // Subscription
  static const premiumSubscription = '/subscription-service/initiate-payment';
  static const basicSubscription = '/coin/purchase';
  static const updateCard = '/subscription-service/update-card';
  static const addCoin = '/coin/add-coin';
  static const getUserCardDetails = '/subscription-service/card-details';
  static const cancelSubscription = '/subscription-service/cancel-subscription';
}
