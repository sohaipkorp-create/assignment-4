import 'Doctor.dart';
import 'Hospital.dart';
import 'Patient.dart';
import 'Serguen.dart';

void main() {

  Patient patient1=Patient(name: "Ahmed", id: 100, age: 30);
  Patient patient2=Patient(name: "Mohamed", id: 101, age: 35);
  Patient patient3=Patient(name: "Sara", id: 102, age: 40);

  patient1.displayInfo();


  List<Patient>PatientsList1=[patient1, patient2,patient3];
  List<Patient>PatientsList2=[patient1, patient2];
  List<Patient>PatientsList3=[patient1];


  Doctor  doctor1=Doctor(name:"Mark", id: 10, specialization: "boons", Patients:PatientsList1 );
  Doctor  doctor2=Doctor(name:"Hamada", id: 11, specialization: "dentist", Patients:PatientsList2 );
  Serguen serguen1=Serguen(name:"Asmaa", id: 12, specialization: "serguery", Patients:PatientsList3);

   doctor1.displayInfo();
   doctor2.displayInfo();


 Hospital hospital = Hospital();
  
  hospital.registerPatient(patient1);
  hospital.registerPatient(patient2);
  hospital.registerPatient(patient3);

  hospital.hireDoctor(doctor1);
  hospital.hireDoctor(serguen1);

serguen1.performSerguery(patient1);

  hospital.showAllDoctors();
  hospital.showAllPatients(); 
}