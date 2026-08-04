import 'package:flutter_riverpod/flutter_riverpod.dart';

class PersonalProfileState {
  final String fullName;
  final String username;
  final String day;
  final String month;
  final String year;
  final String gender; // 'Female', 'Male', 'Skip'
  final String city;
  final String? avatarPath;

  const PersonalProfileState({
    this.fullName = 'Selam Bekele',
    this.username = '@selamb',
    this.day = '14',
    this.month = '03',
    this.year = '1998',
    this.gender = 'Male',
    this.city = 'Addis Ababa',
    this.avatarPath = 'assets/images/avatars/selam_b.png',
  });

  PersonalProfileState copyWith({
    String? fullName,
    String? username,
    String? day,
    String? month,
    String? year,
    String? gender,
    String? city,
    String? avatarPath,
  }) {
    return PersonalProfileState(
      fullName: fullName ?? this.fullName,
      username: username ?? this.username,
      day: day ?? this.day,
      month: month ?? this.month,
      year: year ?? this.year,
      gender: gender ?? this.gender,
      city: city ?? this.city,
      avatarPath: avatarPath ?? this.avatarPath,
    );
  }
}

class PersonalProfileNotifier extends StateNotifier<PersonalProfileState> {
  PersonalProfileNotifier() : super(const PersonalProfileState());

  void setFullName(String value) => state = state.copyWith(fullName: value);
  void setUsername(String value) => state = state.copyWith(username: value);
  void setDob(String d, String m, String y) =>
      state = state.copyWith(day: d, month: m, year: y);
  void setGender(String g) => state = state.copyWith(gender: g);
  void setCity(String c) => state = state.copyWith(city: c);
  void setAvatar(String path) => state = state.copyWith(avatarPath: path);
}

final personalProfileProvider =
    StateNotifierProvider<PersonalProfileNotifier, PersonalProfileState>((ref) {
  return PersonalProfileNotifier();
});
