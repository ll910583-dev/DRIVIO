import 'package:drivio/features/authentication/data/model/authenticated_user_profile.dart';
import 'package:drivio/features/authentication/data/model/social_auth_user.dart';

class SocialAuthResult {
  const SocialAuthResult.newUser(this.user) : profile = null;

  const SocialAuthResult.existingUser(this.user, this.profile);

  final SocialAuthUser user;
  final AuthenticatedUserProfile? profile;

  bool get isNewUser => profile == null;
}
