# Crear algunos hosts de prueba
host1 = Host.create!(
  hostname: "Carlos Fitness",
  email: "carlos@gymexample.com",
  password: "password123"
)

host2 = Host.create!(
  hostname: "Ana Wellness",
  email: "ana@gymexample.com",
  password: "password123"
)

# Crear reservas de prueba
reservations = [
  {
    name: "Clase de Spinning Intensivo",
    description: "Clase grupal de ciclismo indoor con música motivadora y rutinas variadas",
    price: 15000,
    location: "Gimnasio SportLife Las Condes",
    status: "disponible",
    capacity: 20,
    host: host1
  },
  {
    name: "Entrenamiento Personal Premium",
    description: "Sesión personalizada con coach certificado, incluye plan nutricional",
    price: 45000,
    location: "Energy Fitness Club Providencia",
    status: "disponible",
    capacity: 1,
    host: host1
  },
  {
    name: "Yoga Flow",
    description: "Clase de yoga para todos los niveles con enfoque en respiración y flexibilidad",
    price: 12000,
    location: "Wellness Center Vitacura",
    status: "disponible",
    capacity: 15,
    host: host2
  },
  {
    name: "Boot Camp Grupal",
    description: "Entrenamiento militar intensivo con ejercicios funcionales",
    price: 20000,
    location: "Pacific Gym Ñuñoa",
    status: "disponible",
    capacity: 12,
    host: host2
  },
  {
    name: "Pilates Reformer",
    description: "Clase en máquina reformer para fortalecer y tonificar",
    price: 25000,
    location: "Body Tech La Dehesa",
    status: "disponible",
    capacity: 8,
    host: host1
  },
  {
    name: "Zumba Party",
    description: "Baile fitness con ritmos latinos y ejercicios cardiovasculares",
    price: 10000,
    location: "SmartFit Santiago Centro",
    status: "disponible",
    capacity: 25,
    host: host2
  },
  {
    name: "CrossFit WOD",
    description: "Entrenamiento funcional de alta intensidad con coach especializado",
    price: 18000,
    location: "CrossFit Pro Box La Florida",
    status: "disponible",
    capacity: 15,
    host: host1
  },
  {
    name: "TRX Full Body",
    description: "Entrenamiento en suspensión para trabajar todo el cuerpo",
    price: 15000,
    location: "Anytime Fitness Maipú",
    status: "disponible",
    capacity: 10,
    host: host2
  },
  {
    name: "Boxeo Fitness",
    description: "Técnicas de boxeo combinadas con acondicionamiento físico",
    price: 17000,
    location: "Fight Club Gym Independencia",
    status: "disponible",
    capacity: 12,
    host: host1
  },
  {
    name: "Meditación y Mindfulness",
    description: "Sesión guiada de meditación para reducir el estrés",
    price: 12000,
    location: "Zen Fitness Center Macul",
    status: "disponible",
    capacity: 20,
    host: host2
  }
]

# Crear las reservas y sus imágenes
reservations.each do |reservation_data|
  reservation = Reservation.create!(reservation_data)
  
  # Agregar imágenes de ejemplo para cada reserva
  case reservation.name
  when "Clase de Spinning Intensivo"
    Image.create!(reservation: reservation, url: "https://images.unsplash.com/photo-1595078475328-1ab05d0a6a0e?auto=format&fit=crop&w=400")
  when "Entrenamiento Personal Premium"
    Image.create!(reservation: reservation, url: "https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?auto=format&fit=crop&w=400")
  when "Yoga Flow"
    Image.create!(reservation: reservation, url: "https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?auto=format&fit=crop&w=400")
  when "Boot Camp Grupal"
    Image.create!(reservation: reservation, url: "https://images.unsplash.com/photo-1518644730709-0835105d9daa?auto=format&fit=crop&w=400")
  when "Pilates Reformer"
    Image.create!(reservation: reservation, url: "https://images.unsplash.com/photo-1518611012118-696072aa579a?auto=format&fit=crop&w=400")
  when "Zumba Party"
    Image.create!(reservation: reservation, url: "https://images.unsplash.com/photo-1524594152303-9fd13543fe6e?auto=format&fit=crop&w=400")
  when "CrossFit WOD"
    Image.create!(reservation: reservation, url: "https://images.unsplash.com/photo-1541534741688-6078c6bfb5c5?auto=format&fit=crop&w=400")
  when "TRX Full Body"
    Image.create!(reservation: reservation, url: "https://images.unsplash.com/photo-1532029837206-abbe2b7620e3?auto=format&fit=crop&w=400")
  when "Boxeo Fitness"
    Image.create!(reservation: reservation, url: "https://images.unsplash.com/photo-1549719386-74dfcbf7dbed?auto=format&fit=crop&w=400")
  when "Meditación y Mindfulness"
    Image.create!(reservation: reservation, url: "https://images.unsplash.com/photo-1506126613408-eca07ce68773?auto=format&fit=crop&w=400")
  end
end
