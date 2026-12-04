# Demo data is opt-in. Set SEED_DEMO_DATA=true and DEMO_ACCOUNT_PASSWORD
# in the hosting environment before enabling this seed set.
if ENV["SEED_DEMO_DATA"] == "true"
  demo_password = ENV.fetch("DEMO_ACCOUNT_PASSWORD") do
    raise "DEMO_ACCOUNT_PASSWORD must be set when SEED_DEMO_DATA=true"
  end

  raise "DEMO_ACCOUNT_PASSWORD must be at least 12 characters" if demo_password.length < 12

  demo_users = [
    {
      email: "demo.student@capitalconnect.test",
      username: "demo_student",
      first_name: "Amina",
      last_name: "Njoroge",
      phone_number: "+254700000101",
      type: "Student",
      description: "Demo student account for testing flight schedules and bookings."
    },
    {
      email: "demo.student2@capitalconnect.test",
      username: "demo_student2",
      first_name: "Brian",
      last_name: "Otieno",
      phone_number: "+254700000102",
      type: "Student",
      description: "Second demo student account for testing."
    },
    {
      email: "demo.instructor@capitalconnect.test",
      username: "demo_instructor",
      first_name: "Grace",
      last_name: "Wanjiku",
      phone_number: "+254700000103",
      type: "Instructor",
      description: "Demo instructor account for testing flight schedules and bookings."
    },
    {
      email: "demo.instructor2@capitalconnect.test",
      username: "demo_instructor2",
      first_name: "David",
      last_name: "Mwangi",
      phone_number: "+254700000104",
      type: "Instructor",
      description: "Second demo instructor account for testing."
    }
  ]

  users_by_email = {}

  demo_users.each do |attributes|
    user = User.find_or_initialize_by(email: attributes[:email])
    user.assign_attributes(attributes)
    user.password = demo_password
    user.password_confirmation = demo_password
    user.save!
    users_by_email[user.email] = user
  end

  student_one = users_by_email.fetch("demo.student@capitalconnect.test")
  student_two = users_by_email.fetch("demo.student2@capitalconnect.test")
  instructor_one = users_by_email.fetch("demo.instructor@capitalconnect.test")
  instructor_two = users_by_email.fetch("demo.instructor2@capitalconnect.test")

  schedules = [
    {
      student: student_one, instructor: instructor_one, days: 1,
      aircraft: "5Y-CCA", destination: "Wilson Airport Training Circuit",
      duration: "1 hour", start: "08:00", stop: "09:00"
    },
    {
      student: student_two, instructor: instructor_two, days: 2,
      aircraft: "5Y-CCB", destination: "Naivasha Training Route",
      duration: "2 hours", start: "10:00", stop: "12:00"
    },
    {
      student: student_one, instructor: instructor_two, days: 3,
      aircraft: "5Y-CCC", destination: "Nairobi Practice Area",
      duration: "1 hour", start: "13:00", stop: "14:00"
    },
    {
      student: student_two, instructor: instructor_one, days: 5,
      aircraft: "5Y-CCD", destination: "Wilson Airport Navigation Exercise",
      duration: "90 minutes", start: "09:30", stop: "11:00"
    }
  ]

  schedules.each do |item|
    flight_date = Date.current + item[:days]
    start_time = Time.zone.parse(item[:start])
    stop_time = Time.zone.parse(item[:stop])

    schedule = FlightsSchedule.find_or_initialize_by(
      student_id: item[:student].id,
      instructor_id: item[:instructor].id,
      date: flight_date,
      aircraft: item[:aircraft]
    )

    schedule.assign_attributes(
      destination: item[:destination],
      duration: item[:duration],
      time: start_time,
      start_time: start_time,
      stop_time: stop_time
    )
    schedule.save!
  end

  bookings = [
    {
      student: student_one, instructor: instructor_one, days: 1,
      aircraft: "5Y-CCA", destination: "Wilson Airport Training Circuit",
      destinationtype: "Training", duration: "1 hour"
    },
    {
      student: student_two, instructor: instructor_two, days: 2,
      aircraft: "5Y-CCB", destination: "Naivasha Training Route",
      destinationtype: "Training", duration: "2 hours"
    }
  ]

  bookings.each do |item|
    booking = Booking.find_or_initialize_by(
      student_id: item[:student].id,
      instructor_id: item[:instructor].id,
      date: Date.current + item[:days],
      aircraft: item[:aircraft]
    )
    booking.assign_attributes(
      destination: item[:destination],
      destinationtype: item[:destinationtype],
      duration: item[:duration]
    )
    booking.save!
  end

  puts "Capital Connect demo data seeded: 2 students, 2 instructors, 4 schedules, 2 bookings."
else
  puts "Capital Connect demo data skipped. Set SEED_DEMO_DATA=true to enable it."
end
