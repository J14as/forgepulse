Machine.destroy_all

machines = [
  {
    name: "CNC Machine 01",
    serial_number: "CNC-001",
    status: :running,
    location: "Factory Floor A"
  },
  {
    name: "Hydraulic Press 02",
    serial_number: "HP-002",
    status: :down,
    location: "Factory Floor B"
  },
  {
    name: "Robotic Arm 03",
    serial_number: "RA-003",
    status: :maintenance,
    location: "Assembly Unit"
  },
  {
    name: "Laser Cutter 04",
    serial_number: "LC-004",
    status: :running,
    location: "Factory Floor A"
  }
]

machines.each do |attributes|
  Machine.create!(attributes)
end