/// uid : "3e65624c-874a-45ee-b5d9-1dcc0189d40a"
/// name : "আল কুরআন-আত-তাফসীর ও তরজমা"

class Category {
  Category({
      String? uid, 
      String? name,}){
    _uid = uid;
    _name = name;
}

  Category.fromJson(dynamic json) {
    _uid = json['uid'];
    _name = json['name'];
  }
  String? _uid;
  String? _name;
Category copyWith({  String? uid,
  String? name,
}) => Category(  uid: uid ?? _uid,
  name: name ?? _name,
);
  String? get uid => _uid;
  String? get name => _name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['uid'] = _uid;
    map['name'] = _name;
    return map;
  }

}