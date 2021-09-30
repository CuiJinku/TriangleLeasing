# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: 'Star Wars' }, { name: 'Lord of the Rings' }])
#   Character.create(name: 'Luke', movie: movies.first)
Administer.create(admin_id: 'Admin', name: 'John', password: 'Csc@517#2021', email: 'admin@gmail.com', phone_number:'(333) 999 - 2222')

applicants = Applicant.create([
                                {applicant_id: 'rachel', name: 'Rachel Greene', password: 'Rachel@2021',
                                 email: 'rachel@gmail.com', phone_number:'(111) 111 - 1111',
                                 property_applied: 'Crowne Polo',  property_occupied: '', lever: 1},

                                {applicant_id: 'mon1ca', name: 'Monica Geller', password: 'Monica@2021',
                                 email: 'monica@gmail.com', phone_number:'(222) 222 - 2222',
                                 property_applied: 'Crowne Park',  property_occupied: '', lever: 1},

                                {applicant_id: 'j0ey', name: 'Joey Tribbiani', password: 'Joey@2021',
                                 email: 'joey@hotmail.com', phone_number:'(333) 333 - 3333',
                                 property_applied: 'Crowne Oaks',  property_occupied: 'Alaris Village', lever: 1},

                                {applicant_id: 'r0ss', name: 'Ross Geller', password: 'Ross@2021',
                                 email: 'ross@outlook.com', phone_number:'(444) 444 - 444',
                                 property_applied: 'Crowne Polo',  property_occupied: 'Crowne Polo', lever: 1},

                                {applicant_id: 'chand1er', name: 'Chandler Bing', password: 'Chandler@2021',
                                 email: 'chandler@gmail.com', phone_number:'(555) 555 - 5555',
                                 property_applied: 'Alaris Village',  property_occupied: 'Crowne Park', lever: 1},

                                {applicant_id: 'ph0ebe', name: 'Phoebe Buffay', password: 'Phoebe@2021',
                                 email: 'phoebe@gmail.com', phone_number:'(666) 666 - 6666',
                                 property_applied: 'Crowne Oaks',  property_occupied: 'Crowne Oaks', lever: 1},
                              ])

