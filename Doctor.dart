import 'Patient.dart';
import 'User.dart';

class Doctor extends User{

   String specialization ;
   late List<Patient>Patients;

   Doctor({required super.name, required super.id,required this.specialization,required this.Patients});

 String  get getSpecialization=>specialization;
  set setspecialization(String Specialization)
  {
    specialization=Specialization;
  }



  @override
  void displayInfo()
  {
    print('Doctor Info : Name => $name , Id => $id Specialization => $specialization');
    if (Patients.isEmpty) {
      print("   No patients assigned.");
    } 
    else {
      print("   Patients:");
      for (var p in Patients) {
        print("     - ${p.name}");
        }
    }
  }

 void assignPatient(Patient patient) {
    Patients.add(patient);
  }

 
   
  


}