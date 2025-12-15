class ApiEndpoints {
  ApiEndpoints._();

  static const NEWS_LIST = "/api/news";
  static const NEWS_DETAIL = "/api/news/info/{news_id}";
  static const INFORMATION = "/api/information/";
  static const MENU_MAIN = "/api/menu/main";
  static const MENU_SIDE_BAR = "/api/menu/sidebar";

  static const EXAM_LIST = "/api/exam/list";
  static const EXAM_DETAIL = "/api/exam/info/{examId}";
  static const EXAM_HISTORY_LIST = "/api/history/list/{member_id}";
  // Knowledge
  static const KNOWLEDGE_LIST = "/api/knowledges";
  static const KNOWLEDGE_BY_ID = "/api/knowledges/info/{knowledge_id}";

  static const NOTIFICATION_LIST = "/api/noti/list/{member_id}";
  static const NOTIFICATION_READ = "/api/noti/record";

  static const SIGNUP = "/api/member/signup";
  static const VERIFY_OTP = "/api/member/verifyotp";
  static const LOGIN = "/api/member/login";
  static const AUTH_LOGIN = "/api/auth/login";
  static const MEMBER_PROFILE = "/api/member/profile/{id_card}";
  static const CHANGE_PASSWORD = "/api/member/changepwd";
  static const RESET_PASSWORD = "/api/member/resetpwd";
  static const FORGOT_PASSWORD = "/api/member/forgetpwd";
  static const UPDATE_PROFILE = "/api/member/profile_update";
  static const PROVINCE = "/api/member/province";
  static const AMPHUR = "/api/member/amphur/{provinceId}";
  static const DISTRICT = "/api/member/district/{amphurId}";
  static const CAREER = "/api/member/career";
}
