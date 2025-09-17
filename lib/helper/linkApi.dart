// ignore_for_file: constant_identifier_names

class AppLink{
  
  // static const String server="http://10.0.2.2:8000/api";
  //static const String server="http://192.168.68.44:8000/api";
  static const String server="http://127.0.0.1:8000/api";
  //static const String server="http://10.65.11.20:8000/api";


  
  //------------------------------------auth-----------------------------------
  static const String register = "$server/register";
  static const String veryfiCodeSignup = "$server/verify-email";
  static const String login = "$server/login";
  static const String connectWithGoogle = "$server/auth/google";
    static const String logOut = "$server/logout";


  //==================Forget password================//
  static const String forgotpassword="$server/password/email";
  static const String verifycode="$server/password/code/check";
  static const String newPassword="$server/password/reset";
  ///////////////////home////////
  static const String count="$server/home/count";
  static const String events="$server/home/events";
  static const String hosts="$server/home/hosts";

  static const String numOfNotification="$server/notifications/count";
  static const String getNotifications="$server/notifications/user";
  ///////////cartof home
  static const String AllLocationsForCardHome="$server/home/location";
  static const String MoostBookData="$server/get/location/more/reserved";

  static const String postToGetAllFood="$server/home/food";
  static const String postToGetAllDrink="$server/home/drink";
  static const String postToGetAllAccessory="$server/home/accessory";
  static const String postToGetFoodForHomeCard="$server/home/myCart";
  
  /////////////////////host/////////////////
    static const String Governorate="$server/home/location/governorate";
    static const String AllLocations="$server/home/sort/location";
    ////////////////////location detail
    static const String InfoOfLocation="$server/locations";
    static const String locationstatistic="$server/location/statistic/rating";
    static const String CommentAccordingStar="$server/location/show/three/feedbacks";
    static const String AllComments="$server/location/show/all/feedbacks";
    static const String SendCommentAndRate="$server/location/add/feedback";
    static const String ShowUserFeedback="$server/location/show/feedback";
    static const String UpdateFeedback="$server/location/update/feedback";
    static const String DeleteFeedback="$server/location/delete/feedback";

    ////////////////reservationnnnnnnnnnnnnnn
    static const String ReservationDetail="$server/user/events";
    static const String FoodStep="$server/location/food/category";
    static const String DrinkStab="$server/location/drinks/category";
    static const String AccessoryStep="$server/location/accessory/category";

    static const String getFoodByCat="$server/location/food/category/sort";
    static const String getDrinkByCat="$server/location/drinks/category/sort";
    static const String getAccesoryByCat="$server/location/accessories/category/sort";
    static const String addFoodAndDrinkToEvent="$server/user/events";
    static const String addAccessoryToEvent="$server/user/events";
    static const String MyCart="$server/location/get/cart/sort";


    static const String removeItemFromCart="$server/user/cart/remove-item";
    static const String DeleateAllitems="$server/location/delete/all/cart";
    static const String AddItemToCart="$server/user/cart/add-items";
    static const String updateItemQuan="$server/user/cart/update-item";


    static const String AddItemToFav="$server/user/profile/favorites";
    static const String RemoveItemFromFav="$server/user/profile/favorites/remove";


    static const String DeclinedFoodDrink="$server/user/cart/declined_food&drinks";
    static const String DeclinedAccessory="$server/user/cart/declined_accessories";

    /////////////////////order reservation
        static const String OrderReservation="$server/get/reservation";
        static const String generalDataEvent="$server/get/reservation/myReservation/details";
        static const String detailsDataEvent="$server/user/events";
        static const String BillData="$server/get/reservation/myReservation/bill";
        static const String updateDetails="$server/user/events/details";
        static const String generatePDF="$server/download-receipt/event-id";

        static const String removeItemFromSupplement="$server/user/events/supplements/remove";
        static const String updateItemFromSupplement="$server/user/events/supplements/update";

//////////////////category of supplement
        static const String foodCategory="$server/get/reservation/myReservation/food/category";
        static const String drinkCategory="$server/get/reservation/myReservation/drinks/category";
        static const String accessoryCategory="$server/get/reservation/myReservation/accessories/category";

        static const String AddItemToSupp="$server/user/events/supplements/add";


///////////////public
        static const String getDetailsPublic="$server/get/reservation/public/general";
        static const String getFoodSupplementPublic="$server/get/reservation/public/supplement/food";
        static const String getDrinkSupplementPublic="$server/get/reservation/public/supplement/drinks";
        static const String getAccessorySupplementPublic="$server/get/reservation/public/supplement/accessories";
        static const String joinPublicEvent="$server/reservation/public/join";





// //----------------------------------profile---------------------------------
//   static const String general = "$server/user/profile/general";
//   static const String privacy = "$server/user/profile/privacy";
//   static const String favorite = "$server/user/profile/favorites";
//     static const String removeFavorite = "$server/user/profile/favorites/remove";

      //----------------------------------profile---------------------------------
  static const String general = "$server/user/profile/general";
  static const String privacy = "$server/user/profile/privacy";
  static const String favorite = "$server/user/profile/favorites";
  static const String removeFavorite = "$server/user/profile/favorites/remove";
 
  static const String deletAcount = "$server/user/profile/delete-account";
  static const String profilePitcher = "$server/user/profile/picture";


  static const String Wallet = "$server/user/wallet";




  //////////////////////setings////////////////////
    static const String getRating = "$server/user/app/rate";
    static const String updateRate = "$server/user/add/modify/app/rate";
    static const String deleteRate = "$server/user/delete/rate";


    static const String search = "$server/search";
  static const String searchHistory = "$server/history/search";
  static const String deleteSearchHistory = "$server/delete/all/search";
  static const String deleteSearchHistoryById = "$server/delete/one/search";


//---------------------------------------settings--------------------
  //--------------------------lang
  static const String updateLanguage = "$server/user/profile/language";
  static const String getLanguage = "$server/user/language";
  //--------------------------currency
  static const String updateCurrency = "$server/user/profile/currency";
  static const String getCurrency = "$server/user/currency";
  //-------------------------statistics
  static const String getStatisticsDigital = "$server/user/statistics/digital";
  static const String getStatisticsUserCount = "$server/user/statistics/counts";
  static const String getStatisticsScheme = "$server/user/statistics/schemes";

  
  
}