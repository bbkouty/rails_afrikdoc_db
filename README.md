# AfrikDoc – Réserve ton docteur

## 📌 Description

frikDoc est un projet Rails qui simule une plateforme de réservation médicale.
Il met en place trois modèles principaux :
- Doctor : un médecin avec un prénom, un nom, une spécialité et un code postal.
- Patient : un patient avec un prénom et un nom.
- Appointment : un rendez-vous entre un docteur et un patient, avec une date.

> *L’objectif est d’apprendre à manipuler les relations N-N (many-to-many) en Rails.*

## ⚙️ Installation

1. Cloner le projet

```
git clone <url-du-repo>
cd rails_afrikdoc_db
```

2. Installer les dépendances

```
bundle install
```

3. Créer et migrer la base de données

```
rails db:create db:migrate
```

## 🌱 Seed de la base de données

Un seeds.rb est déjà fourni pour insérer :
- 10 Docteurs créés
- 30 Patients créés
- 100 Rendez-vous créés

Lancer le seed
```
rails db:seed
```

## 🧪 Tester dans la console Rails

Ouvre la console :
```
rails c
```
Exemples :
```
Doctor.count        # => 10
Patient.count       # => 30
Appointment.count   # => 100

Doctor.first.patients       # Liste des patients du premier docteur
Patient.first.doctors       # Liste des docteurs du premier patient
Appointment.first.doctor    # Docteur du premier rendez-vous
Appointment.first.patient   # Patient du premier rendez-vous
```

---