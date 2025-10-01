import 'User.dart';

class Patient extends User {
 
 late int age;
 List <String>_medicalHistory=[];

 Patient({required super.name, required super.id , required this.age});
  
  void displayInfo()
  {
    print('Patient Info : Name => $name , Id => $id Age => $age');
    showMedicalHistory();
  }


  List<String> get getMedicalHistory =>_medicalHistory;

  void addMedicalRecord(String record) {
    _medicalHistory.add(record);
  }



  void showMedicalHistory()
  {
    print('${name} Medical History');
    for (var element in _medicalHistory) {
      print(element);
    }
  }

}