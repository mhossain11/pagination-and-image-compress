/// uid : "1dd59375-47d4-4f2f-8a62-f5cbd979b17d"
/// quantity : "72"
/// edition_name : "১১তম"
/// main_price : "820"
/// discount : "30"
/// discount_price : "574"
/// number_of_pages : "1116"
/// paper_category : "বোর্ড বাঁধাই"
/// weight : 1750
/// publish_date : "2021-05-01"

class RunningEditionDetails {
  RunningEditionDetails({
      String? uid, 
      String? quantity, 
      String? editionName, 
      String? mainPrice, 
      String? discount, 
      String? discountPrice, 
      String? numberOfPages, 
      String? paperCategory, 
      num? weight, 
      String? publishDate,}){
    _uid = uid;
    _quantity = quantity;
    _editionName = editionName;
    _mainPrice = mainPrice;
    _discount = discount;
    _discountPrice = discountPrice;
    _numberOfPages = numberOfPages;
    _paperCategory = paperCategory;
    _weight = weight;
    _publishDate = publishDate;
}

  RunningEditionDetails.fromJson(dynamic json) {
    _uid = json['uid'];
    _quantity = json['quantity'];
    _editionName = json['edition_name'];
    _mainPrice = json['main_price'];
    _discount = json['discount'];
    _discountPrice = json['discount_price'];
    _numberOfPages = json['number_of_pages'];
    _paperCategory = json['paper_category'];
    _weight = json['weight'];
    _publishDate = json['publish_date'];
  }
  String? _uid;
  String? _quantity;
  String? _editionName;
  String? _mainPrice;
  String? _discount;
  String? _discountPrice;
  String? _numberOfPages;
  String? _paperCategory;
  num? _weight;
  String? _publishDate;
RunningEditionDetails copyWith({  String? uid,
  String? quantity,
  String? editionName,
  String? mainPrice,
  String? discount,
  String? discountPrice,
  String? numberOfPages,
  String? paperCategory,
  num? weight,
  String? publishDate,
}) => RunningEditionDetails(  uid: uid ?? _uid,
  quantity: quantity ?? _quantity,
  editionName: editionName ?? _editionName,
  mainPrice: mainPrice ?? _mainPrice,
  discount: discount ?? _discount,
  discountPrice: discountPrice ?? _discountPrice,
  numberOfPages: numberOfPages ?? _numberOfPages,
  paperCategory: paperCategory ?? _paperCategory,
  weight: weight ?? _weight,
  publishDate: publishDate ?? _publishDate,
);
  String? get uid => _uid;
  String? get quantity => _quantity;
  String? get editionName => _editionName;
  String? get mainPrice => _mainPrice;
  String? get discount => _discount;
  String? get discountPrice => _discountPrice;
  String? get numberOfPages => _numberOfPages;
  String? get paperCategory => _paperCategory;
  num? get weight => _weight;
  String? get publishDate => _publishDate;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['uid'] = _uid;
    map['quantity'] = _quantity;
    map['edition_name'] = _editionName;
    map['main_price'] = _mainPrice;
    map['discount'] = _discount;
    map['discount_price'] = _discountPrice;
    map['number_of_pages'] = _numberOfPages;
    map['paper_category'] = _paperCategory;
    map['weight'] = _weight;
    map['publish_date'] = _publishDate;
    return map;
  }

}