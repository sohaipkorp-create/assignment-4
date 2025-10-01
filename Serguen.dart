import 'Doctor.dart';
import 'Patient.dart';

class Serguen extends Doctor{

  Serguen({required super.name, required super.id, required super.specialization, required super.Patients});
  
  late int  _numOfSergriesPerformed;

  void performSerguery(Patient patient)
  {
    patient.addMedicalRecord("Surgery performed by Dr. $name ");
    print('Doctor: $name Performing surgery for a patient ${patient.name}' );
    _numOfSergriesPerformed++;
  }
 
 @override
 void displayInfo() {
    super.displayInfo();
    print("   Surgeries Performed: $_numOfSergriesPerformed");
  }


}
