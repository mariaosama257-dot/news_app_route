class SourceData{
  final String SourceId;
  final String SourceName;

  SourceData({required this.SourceId, required this.SourceName});




 factory SourceData.fromJson(Map<String, dynamic> json){
    return SourceData(
      SourceId: json['id']??'',
      SourceName: json['name']??'',
    );
  }
}
// class Person {
//   final String name;
//   final int age;
//
//   Person({required this.name, required this.age});
// }