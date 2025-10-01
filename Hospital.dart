import 'Doctor.dart';
import 'Patient.dart';

class Hospital {
   List<Patient> _Patients=[];
   List <Doctor> _Doctors=[];
  
  void registerPatient(Patient patient) {
    _Patients.add(patient);
    print(" Patient ${patient.name} registered.");
  }

  void hireDoctor(Doctor doctor) {
    _Doctors.add(doctor);
    print(" Doctor ${doctor.name} hired.");
  }

 void assignPatientToDoctor(Patient patient, Doctor doctor) {
    if (_Patients.contains(patient) && _Doctors.contains(doctor)) 
    {
      doctor.assignPatient(patient);
      print(" Assigned ${patient.name} to Dr. ${doctor.name}");
    } else
    {
      print(" Patient or Doctor not found in hospital system.");
    }
  }

void showAllDoctors() {
    print("\n===== Doctors in Hospital =====");
    for (var doc in _Doctors) {
      doc.displayInfo();
    }
  }

  void showAllPatients() {
    print("\n===== Patients in Hospital =====");
    for (var p in _Patients) {
      p.displayInfo();
    }
  }

}