import 'package:dio/dio.dart';
import 'package:iatestpatient/core/networking/api_constant.dart';
import 'package:iatestpatient/features/login/data/models/login_reqeust_body.dart';
import 'package:iatestpatient/features/login/data/models/login_response_body.dart';
import 'package:iatestpatient/features/profile/data/models/profile_data_response_body.dart';
import 'package:iatestpatient/features/signup/data/model/signup_reqeust_body.dart';
import 'package:iatestpatient/features/signup/data/model/signup_response_body.dart';
import 'package:iatestpatient/features/symptoms/data/models/diagonise_reqeust_body.dart';
import 'package:iatestpatient/features/symptoms/data/models/diagonise_response_body.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
part 'api_service.g.dart';

@RestApi(baseUrl: ApiConstant.apiBaseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String? baseUrl}) = _ApiService;

  @POST(ApiConstant.login)
  Future<LoginResponseBody> login(@Body() LoginReqeustBody loginRequestBody);

  @POST(ApiConstant.signupCustomer)
  Future<SignupResponseBody> signup(
    @Body() SignupReqeustBody signUpReqeustBody,
  );

  @POST(ApiConstant.analyze)
  Future<DiagnosisResponseBody> analyzeSymptoms(
    @Body() DiagnosisRequestBody symptomsData,
  );

  @GET(ApiConstant.profile)
  Future<ProfileResponse> getProfile();

  @PUT(ApiConstant.profile)
  Future<ProfileResponse> updateProfile({
    @Field("age") int? age,
    @Field("bloodType") String? bloodType,
  });

  // @POST(ApiConstant.verifiedemail)
  // Future<VerifiedEmailResponseBody> verfiedEmail(
  //   @Body() VerifiedEmailReqeustBody verifiedEmailReqeustBody,
  // );

  // @GET(ApiConstant.products)
  // Future<ProductsResponseModel> getProducts();

  // @GET(ApiConstant.profile)
  // Future<ProfileDataResponseBody> getProfile();

  // @GET(ApiConstant.orders)
  // Future<OrdersResponseBody> getMyOrders();

  // @POST(ApiConstant.logout)
  // Future<LogoutResponseBody> logOut();

  // @GET("${ApiConstant.singleProduct}{id}")
  // Future<ProductResponse> getProductDetails(
  //   @Path("id") String productId,
  // );
}
