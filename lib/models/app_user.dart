class AppUser {
  final String displayName;
  final String email;
  final String phone;
  final String address;
  final String uid;

  new(this.uid,this.displayName, this.email, this.phone, this.address);

  Map<String, dynamic> toJson() {
    return {
      'displayName': displayName,
      'email': email,
      'phone': phone,
      'address': address,
      'userId':uid
    };
  }

  factory AppUser.fromJson(Map<String,dynamic> json){
    return AppUser(json['userId'], json['displayName'], json['email'], json['phone'], json['address']);
  }
}
