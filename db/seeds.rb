# Limpiar datos existentes (opcional, comentar si no quieres borrar)
puts "Limpiando base de datos..."
Review.destroy_all
Image.destroy_all
Reservation.destroy_all
Host.destroy_all
User.destroy_all

# Crear hosts de prueba
puts "Creando hosts..."

hosts = []

hosts << Host.create!(
  hostname: "testhost",
  email: "testhost@g.cl",
  password: "111111"
)

hosts << Host.create!(
  hostname: "Carlos Fitness Pro",
  email: "carlos@gymexample.com",
  password: "password123"
)

hosts << Host.create!(
  hostname: "Ana Wellness Center",
  email: "ana@gymexample.com",
  password: "password123"
)

hosts << Host.create!(
  hostname: "Maria Sports Academy",
  email: "maria@sportsacademy.com",
  password: "password123"
)

hosts << Host.create!(
  hostname: "Juan CrossFit Elite",
  email: "juan@crossfitelite.com",
  password: "password123"
)

hosts << Host.create!(
  hostname: "Sofia Yoga Studio",
  email: "sofia@yogastudio.com",
  password: "password123"
)

hosts << Host.create!(
  hostname: "Pedro Combat Gym",
  email: "pedro@combatgym.com",
  password: "password123"
)

hosts << Host.create!(
  hostname: "Laura Dance Studio",
  email: "laura@dancestudio.com",
  password: "password123"
)

hosts << Host.create!(
  hostname: "Roberto Aqua Fitness",
  email: "roberto@aquafitness.com",
  password: "password123"
)

# Crear usuarios de prueba
puts "Creando usuarios..."
users = []

  users << User.create!(
    username: "testuser",
    email: "testuser@g.cl",
    password: "111111"
  )

10.times do |i|
  users << User.create!(
    username: "usuario#{i + 1}",
    email: "usuario#{i + 1}@example.com",
    password: "password123"
  )
end

# Datos de reservas variadas por categoría
puts "Creando reservas..."

reservations_data = [
  # ========== CATEGORÍA: FUERZA 💪 ==========
  {
    name: "Pesas Libre - Nivel Intermedio",
    description: "Entrenamiento con pesas libres enfocado en técnica y progresión. Incluye barras, mancuernas y kettlebells.",
    price: 18000,
    location: "PowerGym Las Condes",
    status: "disponible",
    capacity: 12,
    reservation_type: "fuerza",
    start_date: Date.today + 1.day,
    end_date: Date.today + 1.day,
    more_info: "Traer toalla y guantes. Nivel intermedio requerido.",
    host: hosts[0]
  },
  {
    name: "Powerlifting Competencia",
    description: "Entrenamiento especializado en los tres levantamientos: sentadilla, press de banca y peso muerto.",
    price: 25000,
    location: "Iron Temple Vitacura",
    status: "disponible",
    capacity: 8,
    reservation_type: "fuerza",
    start_date: Date.today + 2.days,
    end_date: Date.today + 2.days,
    more_info: "Para atletas avanzados. Certificado de coach necesario.",
    host: hosts[0]
  },
  {
    name: "Bodybuilding Hipertrofia",
    description: "Rutina enfocada en ganancia muscular con técnicas de intensidad avanzadas.",
    price: 20000,
    location: "Muscle Factory Providencia",
    status: "disponible",
    capacity: 10,
    reservation_type: "fuerza",
    start_date: Date.today + 3.days,
    end_date: Date.today + 3.days,
    more_info: "Incluye asesoría nutricional básica. Proteína post-entreno disponible.",
    host: hosts[0]
  },
  {
    name: "Fuerza Funcional",
    description: "Combinación de movimientos de fuerza aplicados a la vida diaria.",
    price: 16000,
    location: "FitZone Ñuñoa",
    status: "disponible",
    capacity: 15,
    reservation_type: "fuerza",
    start_date: Date.today + 4.days,
    end_date: Date.today + 4.days,
    more_info: "Apto para todos los niveles. Enfoque en prevención de lesiones.",
    host: hosts[2]
  },
  {
    name: "Strong Woman Training",
    description: "Entrenamiento de fuerza específicamente diseñado para mujeres.",
    price: 19000,
    location: "PowerGym Las Condes",
    status: "disponible",
    capacity: 12,
    reservation_type: "fuerza",
    start_date: Date.today + 5.days,
    end_date: Date.today + 5.days,
    more_info: "Ambiente 100% femenino. Coaches certificadas.",
    host: hosts[0]
  },
  {
    name: "Entrenamiento con Bandas",
    description: "Uso de bandas elásticas para desarrollo de fuerza y movilidad.",
    price: 14000,
    location: "FitZone Ñuñoa",
    status: "disponible",
    capacity: 18,
    reservation_type: "fuerza",
    start_date: Date.today + 6.days,
    end_date: Date.today + 6.days,
    more_info: "Bandas proporcionadas. Ideal para principiantes.",
    host: hosts[2]
  },

  # ========== CATEGORÍA: CARDIO 🏃 ==========
  {
    name: "Spinning Intensivo Matutino",
    description: "Clase grupal de ciclismo indoor con música motivadora y rutinas variadas. Quema hasta 600 calorías.",
    price: 15000,
    location: "CycleHub Santiago Centro",
    status: "disponible",
    capacity: 25,
    reservation_type: "cardio",
    start_date: Date.today + 1.day,
    end_date: Date.today + 1.day,
    more_info: "Traer toalla y botella de agua. Zapatillas especiales disponibles.",
    host: hosts[0]
  },
  {
    name: "HIIT Extremo 30 Minutos",
    description: "Entrenamiento de alta intensidad por intervalos. Máxima quema de calorías en mínimo tiempo.",
    price: 17000,
    location: "Energy Gym Providencia",
    status: "disponible",
    capacity: 20,
    reservation_type: "cardio",
    start_date: Date.today + 2.days,
    end_date: Date.today + 2.days,
    more_info: "30 minutos de pura intensidad. Nivel intermedio-avanzado.",
    host: hosts[2]
  },
  {
    name: "Running Club Urbano",
    description: "Grupo de running por las calles de Santiago. Diferentes ritmos según nivel.",
    price: 8000,
    location: "Parque Forestal (Salida)",
    status: "disponible",
    capacity: 30,
    reservation_type: "cardio",
    start_date: Date.today + 3.days,
    end_date: Date.today + 3.days,
    more_info: "Punto de encuentro: Fuente Alemana. Distancia: 8-10km.",
    host: hosts[2]
  },
  {
    name: "Remo Indoor Challenge",
    description: "Clase de remo en máquina Concept2. Trabajo cardio y fuerza combinados.",
    price: 16000,
    location: "RowFit La Reina",
    status: "disponible",
    capacity: 16,
    reservation_type: "cardio",
    start_date: Date.today + 4.days,
    end_date: Date.today + 4.days,
    more_info: "Introducción técnica incluida. Apto para todos.",
    host: hosts[2]
  },
  {
    name: "Cardio Dance Fitness",
    description: "Cardio divertido con coreografías simples. Alta quema calórica.",
    price: 13000,
    location: "DanceFit Maipú",
    status: "disponible",
    capacity: 35,
    reservation_type: "cardio",
    start_date: Date.today + 5.days,
    end_date: Date.today + 5.days,
    more_info: "No requiere experiencia en baile. Música variada.",
    host: hosts[6]
  },
  {
    name: "Ciclismo de Ruta Grupal",
    description: "Salida en bicicleta de ruta. 40-60km según nivel del grupo.",
    price: 5000,
    location: "Costanera Center (Salida)",
    status: "disponible",
    capacity: 25,
    reservation_type: "cardio",
    start_date: Date.today + 6.days,
    end_date: Date.today + 6.days,
    more_info: "Bicicleta propia. Casco obligatorio. Domingo 8:00 AM.",
    host: hosts[2]
  },
  {
    name: "Step Aeróbico Clásico",
    description: "Clase de step con coreografías y alto gasto calórico.",
    price: 12000,
    location: "RetroFit Vitacura",
    status: "disponible",
    capacity: 22,
    reservation_type: "cardio",
    start_date: Date.today + 7.days,
    end_date: Date.today + 7.days,
    more_info: "Steps proporcionados. Música de los 90s.",
    host: hosts[0]
  },

  # ========== CATEGORÍA: YOGA & PILATES 🧘 ==========
  {
    name: "Hatha Yoga Básico",
    description: "Introducción al Hatha Yoga: posturas fundamentales, respiración y relajación.",
    price: 12000,
    location: "Sofia Yoga Studio Providencia",
    status: "disponible",
    capacity: 18,
    reservation_type: "yoga_pilates",
    start_date: Date.today + 1.day,
    end_date: Date.today + 1.day,
    more_info: "Ideal para principiantes. Mat y props incluidos.",
    host: hosts[4]
  },
  {
    name: "Vinyasa Flow Intenso",
    description: "Yoga dinámico con secuencias fluidas sincronizadas con respiración.",
    price: 15000,
    location: "Flow Yoga Las Condes",
    status: "disponible",
    capacity: 16,
    reservation_type: "yoga_pilates",
    start_date: Date.today + 2.days,
    end_date: Date.today + 2.days,
    more_info: "Nivel intermedio-avanzado. Ritmo desafiante.",
    host: hosts[4]
  },
  {
    name: "Pilates Reformer Avanzado",
    description: "Clase en máquina reformer para fortalecer core y mejorar postura.",
    price: 25000,
    location: "Pilates Pro Vitacura",
    status: "disponible",
    capacity: 8,
    reservation_type: "yoga_pilates",
    start_date: Date.today + 3.days,
    end_date: Date.today + 3.days,
    more_info: "Requiere experiencia previa. Cupos limitados.",
    host: hosts[4]
  },
  {
    name: "Yin Yoga Restaurativo",
    description: "Práctica suave con posturas prolongadas para relajación profunda.",
    price: 14000,
    location: "Zen Studio Ñuñoa",
    status: "disponible",
    capacity: 14,
    reservation_type: "yoga_pilates",
    start_date: Date.today + 4.days,
    end_date: Date.today + 4.days,
    more_info: "Ideal para recuperación. Mantas y bolsters incluidos.",
    host: hosts[4]
  },
  {
    name: "Yoga Prenatal",
    description: "Yoga seguro y beneficioso para embarazadas en cualquier trimestre.",
    price: 16000,
    location: "Mamá Yoga Centro",
    status: "disponible",
    capacity: 10,
    reservation_type: "yoga_pilates",
    start_date: Date.today + 5.days,
    end_date: Date.today + 5.days,
    more_info: "Certificado médico recomendado. Ambiente acogedor.",
    host: hosts[4]
  },
  {
    name: "Pilates Mat Principiantes",
    description: "Pilates en colchoneta para fortalecer y elongar sin máquinas.",
    price: 11000,
    location: "Studio Balance Providencia",
    status: "disponible",
    capacity: 20,
    reservation_type: "yoga_pilates",
    start_date: Date.today + 6.days,
    end_date: Date.today + 6.days,
    more_info: "Sin experiencia previa necesaria. Mats incluidos.",
    host: hosts[1]
  },
  {
    name: "Ashtanga Yoga Serie Primaria",
    description: "Secuencia tradicional de Ashtanga. Práctica exigente y meditativa.",
    price: 17000,
    location: "Ashtanga Santiago Centro",
    status: "disponible",
    capacity: 12,
    reservation_type: "yoga_pilates",
    start_date: Date.today + 7.days,
    end_date: Date.today + 7.days,
    more_info: "Experiencia en yoga recomendada. Estilo tradicional.",
    host: hosts[4]
  },

  # ========== CATEGORÍA: COMBATE 🥊 ==========
  {
    name: "Boxeo Técnico",
    description: "Fundamentos de boxeo: jab, cross, uppercut, defensa. Trabajo de saco y guantes.",
    price: 18000,
    location: "Fight Club Independencia",
    status: "disponible",
    capacity: 16,
    reservation_type: "combate",
    start_date: Date.today + 1.day,
    end_date: Date.today + 1.day,
    more_info: "Guantes disponibles. Vendas propias recomendadas.",
    host: hosts[5]
  },
  {
    name: "Muay Thai Tradicional",
    description: "Arte marcial tailandés: puños, codos, rodillas y patadas.",
    price: 20000,
    location: "Thai Boxing Santiago",
    status: "disponible",
    capacity: 14,
    reservation_type: "combate",
    start_date: Date.today + 2.days,
    end_date: Date.today + 2.days,
    more_info: "Equipo completo necesario. Sparring opcional.",
    host: hosts[5]
  },
  {
    name: "Kickboxing Fitness",
    description: "Combinación de boxeo y patadas con enfoque fitness. Alta quema calórica.",
    price: 16000,
    location: "Kick Studio Providencia",
    status: "disponible",
    capacity: 20,
    reservation_type: "combate",
    start_date: Date.today + 3.days,
    end_date: Date.today + 3.days,
    more_info: "No requiere experiencia. Trabajo de saco principalmente.",
    host: hosts[5]
  },
  {
    name: "Defensa Personal Femenina",
    description: "Técnicas prácticas de defensa personal para mujeres. Empoderamiento y seguridad.",
    price: 17000,
    location: "SafeGirls Gym Las Condes",
    status: "disponible",
    capacity: 18,
    reservation_type: "combate",
    start_date: Date.today + 4.days,
    end_date: Date.today + 4.days,
    more_info: "Solo mujeres. Ambiente seguro y respetuoso.",
    host: hosts[5]
  },
  {
    name: "MMA Principiantes",
    description: "Introducción a las artes marciales mixtas. Striking y grappling básico.",
    price: 22000,
    location: "MMA Chile La Florida",
    status: "disponible",
    capacity: 12,
    reservation_type: "combate",
    start_date: Date.today + 5.days,
    end_date: Date.today + 5.days,
    more_info: "Equipo completo requerido. Coach profesional.",
    host: hosts[5]
  },
  {
    name: "Jiu-Jitsu Brasileño (Gi)",
    description: "Arte marcial de sumisión y control. Técnica sobre fuerza.",
    price: 21000,
    location: "Gracie BJJ Ñuñoa",
    status: "disponible",
    capacity: 16,
    reservation_type: "combate",
    start_date: Date.today + 6.days,
    end_date: Date.today + 6.days,
    more_info: "Kimono (Gi) necesario. Clase respetuosa y técnica.",
    host: hosts[5]
  },

  # ========== CATEGORÍA: FUNCIONAL ⚡ ==========
  {
    name: "CrossFit WOD Diario",
    description: "Workout of the Day variable. Alta intensidad, funcionalidad y comunidad.",
    price: 19000,
    location: "CrossFit Santiago Box",
    status: "disponible",
    capacity: 18,
    reservation_type: "funcional",
    start_date: Date.today + 1.day,
    end_date: Date.today + 1.day,
    more_info: "Escalable a todos los niveles. Equipamiento completo.",
    host: hosts[3]
  },
  {
    name: "TRX Suspension Training",
    description: "Entrenamiento en suspensión para todo el cuerpo usando peso corporal.",
    price: 16000,
    location: "TRX Studio Vitacura",
    status: "disponible",
    capacity: 15,
    reservation_type: "funcional",
    start_date: Date.today + 2.days,
    end_date: Date.today + 2.days,
    more_info: "Correas TRX incluidas. 45 minutos intensos.",
    host: hosts[3]
  },
  {
    name: "Boot Camp Outdoor",
    description: "Entrenamiento militar al aire libre. Ejercicios funcionales variados.",
    price: 14000,
    location: "Parque Araucano",
    status: "disponible",
    capacity: 25,
    reservation_type: "funcional",
    start_date: Date.today + 3.days,
    end_date: Date.today + 3.days,
    more_info: "Sábado 8:00 AM. Cancelación por lluvia.",
    host: hosts[3]
  },
  {
    name: "Calistenia Avanzada",
    description: "Dominadas, fondos, muscle-ups, planchas. Maestría del peso corporal.",
    price: 17000,
    location: "BarZone Parque Quinta Normal",
    status: "disponible",
    capacity: 12,
    reservation_type: "funcional",
    start_date: Date.today + 4.days,
    end_date: Date.today + 4.days,
    more_info: "Nivel intermedio-avanzado. Barras del parque.",
    host: hosts[3]
  },
  {
    name: "Functional HIIT Circuit",
    description: "Circuito de estaciones funcionales con trabajo por intervalos.",
    price: 15000,
    location: "FunctionalFit Providencia",
    status: "disponible",
    capacity: 20,
    reservation_type: "funcional",
    start_date: Date.today + 5.days,
    end_date: Date.today + 5.days,
    more_info: "Cambio de estación cada minuto. Muy dinámico.",
    host: hosts[2]
  },
  {
    name: "Olympic Lifting",
    description: "Levantamientos olímpicos: snatch y clean & jerk. Técnica y potencia.",
    price: 23000,
    location: "Weightlifting Academy Las Condes",
    status: "disponible",
    capacity: 10,
    reservation_type: "funcional",
    start_date: Date.today + 6.days,
    end_date: Date.today + 6.days,
    more_info: "Requiere experiencia básica. Coach certificado.",
    host: hosts[3]
  },
  {
    name: "Kettlebell Warriors",
    description: "Entrenamiento completo con pesas rusas. Fuerza y cardio combinados.",
    price: 16000,
    location: "KB Studio Ñuñoa",
    status: "disponible",
    capacity: 14,
    reservation_type: "funcional",
    start_date: Date.today + 7.days,
    end_date: Date.today + 7.days,
    more_info: "Kettlebells de todos los pesos disponibles.",
    host: hosts[2]
  },

  # ========== CATEGORÍA: BAILE 💃 ==========
  {
    name: "Zumba Party Weekend",
    description: "Baile fitness con ritmos latinos. Diversión garantizada y alta quema calórica.",
    price: 11000,
    location: "Zumba Chile Santiago Centro",
    status: "disponible",
    capacity: 40,
    reservation_type: "baile",
    start_date: Date.today + 1.day,
    end_date: Date.today + 1.day,
    more_info: "Sábado 11:00 AM. Todos los niveles. Ambiente festivo.",
    host: hosts[6]
  },
  {
    name: "Salsa y Bachata Social",
    description: "Aprende pasos básicos de salsa y bachata en ambiente social.",
    price: 13000,
    location: "SalsaViva Providencia",
    status: "disponible",
    capacity: 30,
    reservation_type: "baile",
    start_date: Date.today + 2.days,
    end_date: Date.today + 2.days,
    more_info: "Rotación de parejas. No es necesario venir en pareja.",
    host: hosts[6]
  },
  {
    name: "Reggaeton Fitness",
    description: "Coreografías de reggaeton con movimientos fitness. Pura energía.",
    price: 12000,
    location: "Urban Dance Studio Maipú",
    status: "disponible",
    capacity: 35,
    reservation_type: "baile",
    start_date: Date.today + 3.days,
    end_date: Date.today + 3.days,
    more_info: "Música actual. Coreografía fácil de seguir.",
    host: hosts[6]
  },
  {
    name: "Hip Hop Choreography",
    description: "Aprende coreografías de hip hop. Estilo urbano y actitud.",
    price: 14000,
    location: "StreetDance Academy Ñuñoa",
    status: "disponible",
    capacity: 25,
    reservation_type: "baile",
    start_date: Date.today + 4.days,
    end_date: Date.today + 4.days,
    more_info: "Ropa cómoda y zapatillas urbanas. Nivel básico-intermedio.",
    host: hosts[6]
  },
  {
    name: "Bailoterapia Mix",
    description: "Mezcla de todos los ritmos: salsa, pop, reggaeton, cumbia. Diversión pura.",
    price: 10000,
    location: "DanceFit La Florida",
    status: "disponible",
    capacity: 45,
    reservation_type: "baile",
    start_date: Date.today + 5.days,
    end_date: Date.today + 5.days,
    more_info: "Viernes 19:30. Sin coreografías complicadas.",
    host: hosts[6]
  },
  {
    name: "Kpop Dance Class",
    description: "Aprende coreografías de tus grupos favoritos de Kpop.",
    price: 13000,
    location: "Kpop Dance Chile Providencia",
    status: "disponible",
    capacity: 30,
    reservation_type: "baile",
    start_date: Date.today + 6.days,
    end_date: Date.today + 6.days,
    more_info: "BTS, Blackpink, Stray Kids y más. Muy divertido.",
    host: hosts[6]
  },

  # ========== CATEGORÍA: ACUÁTICO 🏊 ==========
  {
    name: "Natación Adultos Principiantes",
    description: "Clases de natación para adultos sin experiencia. Método progresivo.",
    price: 22000,
    location: "Piscina Temperada Ñuñoa",
    status: "disponible",
    capacity: 12,
    reservation_type: "acuatico",
    start_date: Date.today + 1.day,
    end_date: Date.today + 1.day,
    more_info: "Gorro y lentes incluidos. Agua 28°C.",
    host: hosts[7]
  },
  {
    name: "Aquagym Intenso",
    description: "Gimnasia acuática de alta intensidad. Bajo impacto articular.",
    price: 15000,
    location: "AquaFit Center Providencia",
    status: "disponible",
    capacity: 25,
    reservation_type: "acuatico",
    start_date: Date.today + 2.days,
    end_date: Date.today + 2.days,
    more_info: "Música motivadora. Gorro requerido.",
    host: hosts[7]
  },
  {
    name: "Natación Técnica - Perfeccionamiento",
    description: "Mejora tu técnica en los cuatro estilos. Para nadadores intermedios.",
    price: 24000,
    location: "Club Natación Las Condes",
    status: "disponible",
    capacity: 10,
    reservation_type: "acuatico",
    start_date: Date.today + 3.days,
    end_date: Date.today + 3.days,
    more_info: "Análisis de video incluido. Coach especializado.",
    host: hosts[7]
  },
  {
    name: "Aqua Zumba",
    description: "Zumba en el agua. Diversión y ejercicio con bajo impacto.",
    price: 14000,
    location: "Piscina Municipal La Reina",
    status: "disponible",
    capacity: 30,
    reservation_type: "acuatico",
    start_date: Date.today + 4.days,
    end_date: Date.today + 4.days,
    more_info: "Música latina. Ambiente festivo y alegre.",
    host: hosts[7]
  },
  {
    name: "Hidroginástica Tercera Edad",
    description: "Ejercicio acuático suave diseñado para adultos mayores.",
    price: 13000,
    location: "Piscina Senior Vitacura",
    status: "disponible",
    capacity: 20,
    reservation_type: "acuatico",
    start_date: Date.today + 5.days,
    end_date: Date.today + 5.days,
    more_info: "Agua temperada. Instructora geriatra. Muy seguro.",
    host: hosts[7]
  },
  {
    name: "Aqua Running",
    description: "Correr en agua profunda con chaleco de flotación. Cero impacto.",
    price: 17000,
    location: "DeepWater Training Maipú",
    status: "disponible",
    capacity: 15,
    reservation_type: "acuatico",
    start_date: Date.today + 6.days,
    end_date: Date.today + 6.days,
    more_info: "Chalecos incluidos. Ideal para rehabilitación.",
    host: hosts[7]
  },

  # ========== CATEGORÍA: BIENESTAR 🧘‍♀️ ==========
  {
    name: "Meditación Mindfulness",
    description: "Práctica de meditación guiada para reducir estrés y mejorar concentración.",
    price: 10000,
    location: "Zen Center Santiago",
    status: "disponible",
    capacity: 30,
    reservation_type: "bienestar",
    start_date: Date.today + 1.day,
    end_date: Date.today + 1.day,
    more_info: "Silencio absoluto. Cojines proporcionados. Llegar 10 min antes.",
    host: hosts[1]
  },
  {
    name: "Masaje Terapéutico Deportivo",
    description: "Sesión individual de masaje para recuperación muscular.",
    price: 35000,
    location: "Sports Therapy Vitacura",
    status: "disponible",
    capacity: 1,
    reservation_type: "bienestar",
    start_date: Date.today + 2.days,
    end_date: Date.today + 2.days,
    more_info: "50 minutos. Aceites aromáticos. Kinesiólogo profesional.",
    host: hosts[1]
  },
  {
    name: "Stretching Profundo",
    description: "Clase de estiramientos prolongados para mejorar flexibilidad y relajación.",
    price: 12000,
    location: "Flexibility Studio Providencia",
    status: "disponible",
    capacity: 20,
    reservation_type: "bienestar",
    start_date: Date.today + 3.days,
    end_date: Date.today + 3.days,
    more_info: "Ideal post-entreno. Música relajante. Mats incluidos.",
    host: hosts[1]
  },
  {
    name: "Taller de Respiración",
    description: "Aprende técnicas de respiración para manejo de estrés y energía.",
    price: 15000,
    location: "Breathwork Chile Las Condes",
    status: "disponible",
    capacity: 25,
    reservation_type: "bienestar",
    start_date: Date.today + 4.days,
    end_date: Date.today + 4.days,
    more_info: "Técnicas de pranayama y Wim Hof. Transformador.",
    host: hosts[4]
  },
  {
    name: "Yoga Nidra - Sueño Consciente",
    description: "Meditación guiada en posición horizontal. Relajación profunda.",
    price: 13000,
    location: "Nidra Studio Ñuñoa",
    status: "disponible",
    capacity: 18,
    reservation_type: "bienestar",
    start_date: Date.today + 5.days,
    end_date: Date.today + 5.days,
    more_info: "Traer manta. Luces tenues. Muy restaurativo.",
    host: hosts[4]
  },
  {
    name: "Foam Rolling & Movilidad",
    description: "Auto-masaje con rodillos y técnicas de movilidad articular.",
    price: 11000,
    location: "Recovery Lab Maipú",
    status: "disponible",
    capacity: 16,
    reservation_type: "bienestar",
    start_date: Date.today + 6.days,
    end_date: Date.today + 6.days,
    more_info: "Rodillos y pelotas proporcionados. Muy efectivo.",
    host: hosts[1]
  },
  {
    name: "Baño de Gong Sonoro",
    description: "Terapia de sonido con gongs y cuencos tibetanos. Experiencia única.",
    price: 18000,
    location: "Sound Healing Santiago Centro",
    status: "disponible",
    capacity: 20,
    reservation_type: "bienestar",
    start_date: Date.today + 7.days,
    end_date: Date.today + 7.days,
    more_info: "Acostados en colchonetas. Mantas incluidas. 75 minutos.",
    host: hosts[4]
  }
]

# URLs de imágenes por categoría
image_urls = {
  fuerza: [
    "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?auto=format&fit=crop&w=400",
    "https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?auto=format&fit=crop&w=400",
    "https://images.unsplash.com/photo-1605296867304-46d5465a13f1?auto=format&fit=crop&w=400"
  ],
  cardio: [
    "https://images.unsplash.com/photo-1595078475328-1ab05d0a6a0e?auto=format&fit=crop&w=400",
    "https://images.unsplash.com/photo-1552674605-db6ffd4facb5?auto=format&fit=crop&w=400",
    "https://images.unsplash.com/photo-1538805060514-97d9cc17730c?auto=format&fit=crop&w=400"
  ],
  yoga_pilates: [
    "https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?auto=format&fit=crop&w=400",
    "https://images.unsplash.com/photo-1506126613408-eca07ce68773?auto=format&fit=crop&w=400",
    "https://images.unsplash.com/photo-1518611012118-696072aa579a?auto=format&fit=crop&w=400"
  ],
  combate: [
    "https://images.unsplash.com/photo-1549719386-74dfcbf7dbed?auto=format&fit=crop&w=400",
    "https://images.unsplash.com/photo-1555597408-26bc8e548a46?auto=format&fit=crop&w=400",
    "https://images.unsplash.com/photo-1555597673-b21d5c935865?auto=format&fit=crop&w=400"
  ],
  funcional: [
    "https://images.unsplash.com/photo-1541534741688-6078c6bfb5c5?auto=format&fit=crop&w=400",
    "https://images.unsplash.com/photo-1532029837206-abbe2b7620e3?auto=format&fit=crop&w=400",
    "https://images.unsplash.com/photo-1517836357463-d25dfeac3438?auto=format&fit=crop&w=400"
  ],
  baile: [
    "https://images.unsplash.com/photo-1524594152303-9fd13543fe6e?auto=format&fit=crop&w=400",
    "https://images.unsplash.com/photo-1504609773096-104ff2c73ba4?auto=format&fit=crop&w=400",
    "https://images.unsplash.com/photo-1547153760-18fc86324498?auto=format&fit=crop&w=400"
  ],
  acuatico: [
    "https://images.unsplash.com/photo-1560089168-6516081f5bf1?auto=format&fit=crop&w=400",
    "https://images.unsplash.com/photo-1519315901367-f34ff9154487?auto=format&fit=crop&w=400",
    "https://images.unsplash.com/photo-1530549387789-4c1017266635?auto=format&fit=crop&w=400"
  ],
  bienestar: [
    "https://images.unsplash.com/photo-1506126613408-eca07ce68773?auto=format&fit=crop&w=400",
    "https://images.unsplash.com/photo-1545205597-3d9d02c29597?auto=format&fit=crop&w=400",
    "https://images.unsplash.com/photo-1540555700478-4be289fbecef?auto=format&fit=crop&w=400"
  ]
}

# Crear las reservas con imágenes
reservations_data.each_with_index do |reservation_data, index|
  reservation = Reservation.create!(reservation_data)
  
  # Asignar imagen según categoría
  category_key = reservation.reservation_type.to_sym
  images = image_urls[category_key] || image_urls[:fuerza]
  
  # Agregar 1-2 imágenes por reserva
  Image.create!(reservation: reservation, url: images.sample)
  Image.create!(reservation: reservation, url: images.sample) if index.even?
  #Imagen distinta para test
  Image.create!(reservation: reservation, url: "https://media.cnn.com/api/v1/images/stellar/prod/220901031603-02-erling-haaland-hattrick-nottingham-forest.jpg?q=w_1160,c_fill/f_webp")
  
  puts "✓ Creada: #{reservation.name} (#{reservation.reservation_type})"
end

# Crear algunas reviews de ejemplo
puts "\nCreando reviews..."
sample_reviews = [
  { rating: 5, description: "¡Excelente clase! El instructor fue muy atento y motivador." },
  { rating: 4, description: "Muy buena experiencia, lo recomiendo. Solo mejoraría la ventilación del lugar." },
  { rating: 5, description: "Superó mis expectativas. Volveré sin duda." },
  { rating: 3, description: "Estuvo bien, pero esperaba un poco más de intensidad." },
  { rating: 5, description: "Increíble! Me encantó la energía del grupo." },
  { rating: 4, description: "Buena relación calidad-precio. Instalaciones limpias." },
  { rating: 5, description: "El mejor entrenamiento que he tenido. Muy profesional." },
  { rating: 4, description: "Muy recomendable para principiantes." },
  { rating: 5, description: "Ambiente increíble y coach motivador. 10/10" },
  { rating: 3, description: "Bueno pero un poco caro para lo que ofrece." }
]

# Agregar reviews a algunas reservas
Reservation.all.sample(30).each do |reservation|
  rand(1..3).times do
    review_data = sample_reviews.sample
    Review.create!(
      reservation: reservation,
      user: users.sample,
      rating: review_data[:rating],
      description: review_data[:description]
    )
  end
end

puts "\n" + "="*60
puts "Seeds completados exitosamente!"
puts "="*60
puts "Hosts creados: #{Host.count}"
puts "Usuarios creados: #{User.count}"
puts "Reservas creadas: #{Reservation.count}"
puts "\nReservas por categoría:"
Reservation.group(:reservation_type).count.each do |type, count|
  emoji = case type
          when "fuerza" then "💪"
          when "cardio" then "🏃"
          when "yoga_pilates" then "🧘"
          when "combate" then "🥊"
          when "funcional" then "⚡"
          when "baile" then "💃"
          when "acuatico" then "🏊"
          when "bienestar" then "🧘‍♀️"
          else "📦"
          end
  puts "  #{emoji} #{type.titleize}: #{count}"
end
puts "\nImágenes creadas: #{Image.count}"
puts "Reviews creadas: #{Review.count}"
puts "="*60

hosts << Host.create!(
  hostname: "Ana Wellness Center",
  email: "ana@gymexample.com",
  password: "password123"
)

hosts << Host.create!(
  hostname: "Maria Sports Academy",
  email: "maria@sportsacademy.com",
  password: "password123"
)

hosts << Host.create!(
  hostname: "Juan CrossFit Elite",
  email: "juan@crossfitelite.com",
  password: "password123"
)

hosts << Host.create!(
  hostname: "Sofia Yoga Studio",
  email: "sofia@yogastudio.com",
  password: "password123"
)

# Crear usuarios de prueba
puts "Creando usuarios..."
users = []

5.times do |i|
  users << User.create!(
    username: "usuario#{i + 1}",
    email: "usuario#{i + 1}@example.com",
    password: "password123"
  )
end

# Datos de reservas variadas
puts "Creando reservas..."

reservations_data = [
  # Reservas de host1 - Carlos Fitness Pro
  {
    name: "Spinning Intensivo Matutino",
    description: "Clase grupal de ciclismo indoor con música motivadora y rutinas variadas. Ideal para quemar calorías y mejorar resistencia cardiovascular.",
    price: 15000,
    location: "Gimnasio SportLife Las Condes",
    status: "disponible",
    capacity: 20,
    reservation_type: "grupal",
    start_date: Date.today + 1.day,
    end_date: Date.today + 1.day,
    more_info: "Traer toalla y botella de agua. Incluye préstamo de zapatillas especiales.",
    host: hosts[0]
  },
  {
    name: "Entrenamiento Personal Premium",
    description: "Sesión personalizada con coach certificado, incluye plan nutricional y evaluación física completa.",
    price: 45000,
    location: "Energy Fitness Club Providencia",
    status: "disponible",
    capacity: 1,
    reservation_type: "personal",
    start_date: Date.today + 2.days,
    end_date: Date.today + 2.days,
    more_info: "Requiere evaluación previa. Duración 60 minutos. Incluye mediciones corporales.",
    host: hosts[0]
  },
  {
    name: "Boot Camp Outdoor Semanal",
    description: "Entrenamiento militar intensivo con ejercicios funcionales al aire libre durante toda la semana.",
    price: 80000,
    location: "Parque Araucano Las Condes",
    status: "disponible",
    capacity: 15,
    reservation_type: "grupal",
    start_date: Date.today + 3.days,
    end_date: Date.today + 9.days,
    more_info: "De lunes a viernes 7:00 AM. Incluye plan de alimentación básico. Cancelación por lluvia.",
    host: hosts[0]
  },
  {
    name: "Funcional Vespertino",
    description: "Entrenamiento funcional mixto con pesas rusas, bandas y peso corporal.",
    price: 18000,
    location: "Energy Fitness Club Providencia",
    status: "disponible",
    capacity: 12,
    reservation_type: "grupal",
    start_date: Date.today + 4.days,
    end_date: Date.today + 4.days,
    more_info: "Horario: 19:00-20:00. Nivel intermedio-avanzado.",
    host: hosts[0]
  },
  {
    name: "Stretching y Movilidad",
    description: "Clase enfocada en flexibilidad, movilidad articular y prevención de lesiones.",
    price: 12000,
    location: "Energy Fitness Club Providencia",
    status: "pausada",
    capacity: 15,
    reservation_type: "grupal",
    start_date: Date.today + 10.days,
    end_date: Date.today + 10.days,
    more_info: "Apto para todos los niveles. Se proporciona mat.",
    host: hosts[0]
  },

  # Reservas de host2 - Ana Wellness Center
  {
    name: "Yoga Flow Multinivel",
    description: "Clase de yoga para todos los niveles con enfoque en respiración, flexibilidad y consciencia corporal.",
    price: 12000,
    location: "Wellness Center Vitacura",
    status: "disponible",
    capacity: 18,
    reservation_type: "grupal",
    start_date: Date.today + 1.day,
    end_date: Date.today + 1.day,
    more_info: "Traer mat propio o arrendar por $2000. Ropa cómoda requerida.",
    host: hosts[1]
  },
  {
    name: "Pilates Reformer Avanzado",
    description: "Clase en máquina reformer para fortalecer y tonificar con énfasis en core y postura.",
    price: 25000,
    location: "Body Tech La Dehesa",
    status: "disponible",
    capacity: 8,
    reservation_type: "grupal",
    start_date: Date.today + 2.days,
    end_date: Date.today + 2.days,
    more_info: "Requiere experiencia previa en Pilates. Cupos limitados.",
    host: hosts[1]
  },
  {
    name: "Zumba Party Weekend",
    description: "Baile fitness con ritmos latinos y ejercicios cardiovasculares. Diversión garantizada!",
    price: 10000,
    location: "SmartFit Santiago Centro",
    status: "disponible",
    capacity: 30,
    reservation_type: "grupal",
    start_date: Date.today + 5.days,
    end_date: Date.today + 5.days,
    more_info: "Sábado 11:00 AM. Todos los niveles bienvenidos. Ambiente festivo.",
    host: hosts[1]
  },
  {
    name: "Meditación Mindfulness",
    description: "Sesión guiada de meditación para reducir el estrés, mejorar concentración y bienestar emocional.",
    price: 8000,
    location: "Zen Fitness Center Macul",
    status: "disponible",
    capacity: 25,
    reservation_type: "grupal",
    start_date: Date.today + 3.days,
    end_date: Date.today + 3.days,
    more_info: "Silencio absoluto. Cojines proporcionados. Llegar 10 min antes.",
    host: hosts[1]
  },
  {
    name: "Terapia de Masajes Deportivos",
    description: "Sesión individual de masaje terapéutico para recuperación muscular y alivio de tensiones.",
    price: 35000,
    location: "Wellness Center Vitacura",
    status: "disponible",
    capacity: 1,
    reservation_type: "personal",
    start_date: Date.today + 6.days,
    end_date: Date.today + 6.days,
    more_info: "Duración 50 minutos. Aceites aromáticos incluidos. Indicar zonas de dolor.",
    host: hosts[1]
  },

  # Reservas de host3 - Maria Sports Academy
  {
    name: "Natación Adultos Principiantes",
    description: "Clases de natación para adultos sin experiencia previa. Método progresivo y personalizado.",
    price: 22000,
    location: "Piscina Municipal Ñuñoa",
    status: "disponible",
    capacity: 10,
    reservation_type: "grupal",
    start_date: Date.today + 7.days,
    end_date: Date.today + 7.days,
    more_info: "Incluye gorro y lentes. Vestidores y duchas disponibles.",
    host: hosts[2]
  },
  {
    name: "Tenis Intermedio",
    description: "Clases técnicas de tenis para jugadores con nivel básico consolidado.",
    price: 28000,
    location: "Club Deportivo Manquehue",
    status: "disponible",
    capacity: 6,
    reservation_type: "grupal",
    start_date: Date.today + 4.days,
    end_date: Date.today + 4.days,
    more_info: "Traer raqueta propia. Pelotas incluidas. Cancha techada.",
    host: hosts[2]
  },
  {
    name: "Padel Principiantes",
    description: "Introducción al padel: técnicas básicas, reglas y práctica en cancha.",
    price: 20000,
    location: "Padel Arena La Reina",
    status: "disponible",
    capacity: 8,
    reservation_type: "grupal",
    start_date: Date.today + 8.days,
    end_date: Date.today + 8.days,
    more_info: "Paletas disponibles para préstamo. Nivel cero bienvenido.",
    host: hosts[2]
  },
  {
    name: "Entrenamiento Funcional HIIT",
    description: "Entrenamiento de alta intensidad por intervalos. Quema grasa y mejora condición física.",
    price: 16000,
    location: "Sports Academy Providencia",
    status: "disponible",
    capacity: 14,
    reservation_type: "grupal",
    start_date: Date.today + 2.days,
    end_date: Date.today + 2.days,
    more_info: "40 minutos de pura intensidad. Nivel intermedio requerido.",
    host: hosts[2]
  },
  {
    name: "Running Club Mensual",
    description: "Grupo de entrenamiento de running con plan estructurado para mejorar tiempos y resistencia.",
    price: 50000,
    location: "Parque Bicentenario Vitacura",
    status: "disponible",
    capacity: 20,
    reservation_type: "grupal",
    start_date: Date.today + 1.day,
    end_date: Date.today + 30.days,
    more_info: "3 sesiones semanales. Incluye asesoría técnica y planes personalizados. Grupo WhatsApp.",
    host: hosts[2]
  },

  # Reservas de host4 - Juan CrossFit Elite
  {
    name: "CrossFit WOD Diario",
    description: "Entrenamiento funcional de alta intensidad con coach especializado. Workout of the Day variable.",
    price: 18000,
    location: "CrossFit Pro Box La Florida",
    status: "disponible",
    capacity: 16,
    reservation_type: "grupal",
    start_date: Date.today + 1.day,
    end_date: Date.today + 1.day,
    more_info: "Escalable a todos los niveles. Incluye calentamiento y movilidad. Equipamiento completo.",
    host: hosts[3]
  },
  {
    name: "Olympic Lifting Técnico",
    description: "Clase especializada en levantamiento olímpico: snatch y clean & jerk. Técnica y potencia.",
    price: 22000,
    location: "CrossFit Pro Box La Florida",
    status: "disponible",
    capacity: 10,
    reservation_type: "grupal",
    start_date: Date.today + 3.days,
    end_date: Date.today + 3.days,
    more_info: "Nivel intermedio-avanzado. Requiere conocimiento de técnica básica.",
    host: hosts[3]
  },
  {
    name: "Gymnastics & Skills",
    description: "Clase enfocada en habilidades gimnásticas: handstands, muscle-ups, pistols, etc.",
    price: 20000,
    location: "CrossFit Pro Box La Florida",
    status: "disponible",
    capacity: 12,
    reservation_type: "grupal",
    start_date: Date.today + 5.days,
    end_date: Date.today + 5.days,
    more_info: "Progresiones adaptadas. Anillos, barras y parallettes disponibles.",
    host: hosts[3]
  },
  {
    name: "Open Gym - Acceso Libre",
    description: "Acceso libre al box para entrenar por tu cuenta. Equipamiento completo disponible.",
    price: 12000,
    location: "CrossFit Pro Box La Florida",
    status: "disponible",
    capacity: 20,
    reservation_type: "personal",
    start_date: Date.today + 2.days,
    end_date: Date.today + 2.days,
    more_info: "2 horas de acceso. Sin coaching. Debe saber usar equipamiento.",
    host: hosts[3]
  },
  {
    name: "CrossFit Programa Competencia",
    description: "Programa intensivo de 3 meses para atletas que quieren competir. Incluye programación avanzada.",
    price: 250000,
    location: "CrossFit Pro Box La Florida",
    status: "no_disponible",
    capacity: 8,
    reservation_type: "grupal",
    start_date: Date.today + 14.days,
    end_date: Date.today + 104.days,
    more_info: "Evaluación física requerida. 5 sesiones semanales. Nutrición incluida.",
    host: hosts[3]
  },

  # Reservas de host5 - Sofia Yoga Studio
  {
    name: "Hatha Yoga Básico",
    description: "Introducción al Hatha Yoga: posturas fundamentales, respiración y relajación.",
    price: 11000,
    location: "Sofia Yoga Studio Providencia",
    status: "disponible",
    capacity: 16,
    reservation_type: "grupal",
    start_date: Date.today + 1.day,
    end_date: Date.today + 1.day,
    more_info: "Ideal para principiantes. Mat y props incluidos.",
    host: hosts[4]
  },
  {
    name: "Vinyasa Flow Intenso",
    description: "Yoga dinámico con secuencias fluidas sincronizadas con respiración. Nivel intermedio-avanzado.",
    price: 14000,
    location: "Sofia Yoga Studio Providencia",
    status: "disponible",
    capacity: 14,
    reservation_type: "grupal",
    start_date: Date.today + 2.days,
    end_date: Date.today + 2.days,
    more_info: "Ritmo desafiante. Buena condición física recomendada.",
    host: hosts[4]
  },
  {
    name: "Yin Yoga Restaurativo",
    description: "Práctica suave y profunda con posturas prolongadas para relajación y flexibilidad profunda.",
    price: 13000,
    location: "Sofia Yoga Studio Providencia",
    status: "disponible",
    capacity: 12,
    reservation_type: "grupal",
    start_date: Date.today + 4.days,
    end_date: Date.today + 4.days,
    more_info: "Ideal para recuperación y estrés. Mantas y bolsters proporcionados.",
    host: hosts[4]
  },
  {
    name: "Yoga Prenatal",
    description: "Yoga especialmente diseñado para embarazadas. Seguro y beneficioso para mamá y bebé.",
    price: 15000,
    location: "Sofia Yoga Studio Providencia",
    status: "disponible",
    capacity: 8,
    reservation_type: "grupal",
    start_date: Date.today + 6.days,
    end_date: Date.today + 6.days,
    more_info: "Cualquier trimestre. Modificaciones según etapa. Ambiente acogedor.",
    host: hosts[4]
  },
  {
    name: "Meditación Guiada Semanal",
    description: "Programa semanal de meditación con diferentes técnicas: vipassana, mindfulness, visualización.",
    price: 40000,
    location: "Sofia Yoga Studio Providencia",
    status: "disponible",
    capacity: 20,
    reservation_type: "grupal",
    start_date: Date.today + 7.days,
    end_date: Date.today + 35.days,
    more_info: "4 sesiones (jueves 20:00). Incluye material digital y comunidad online.",
    host: hosts[4]
  },
  {
    name: "Retiro de Yoga Fin de Semana",
    description: "Retiro de 2 días en la montaña: yoga, meditación, comida vegetariana y naturaleza.",
    price: 120000,
    location: "Cajón del Maipo",
    status: "disponible",
    capacity: 15,
    reservation_type: "grupal",
    start_date: Date.today + 21.days,
    end_date: Date.today + 23.days,
    more_info: "Incluye alojamiento, comidas, transporte desde Santiago. 6 sesiones de yoga.",
    host: hosts[4]
  },

  # Más reservas variadas adicionales
  {
    name: "TRX Full Body",
    description: "Entrenamiento en suspensión para trabajar todo el cuerpo con peso corporal.",
    price: 15000,
    location: "Anytime Fitness Maipú",
    status: "disponible",
    capacity: 10,
    reservation_type: "grupal",
    start_date: Date.today + 3.days,
    end_date: Date.today + 3.days,
    more_info: "Correas TRX incluidas. Clase 45 minutos.",
    host: hosts[0]
  },
  {
    name: "Boxeo Técnico",
    description: "Técnicas de boxeo, trabajo de saco y guantes. Mejora coordinación y cardio.",
    price: 17000,
    location: "Fight Club Gym Independencia",
    status: "disponible",
    capacity: 12,
    reservation_type: "grupal",
    start_date: Date.today + 4.days,
    end_date: Date.today + 4.days,
    more_info: "Guantes disponibles para préstamo. Vendas propias recomendadas.",
    host: hosts[3]
  },
  {
    name: "Stretching Post-Entreno",
    description: "Clase corta de estiramientos profundos ideal después de entrenar.",
    price: 8000,
    location: "Energy Fitness Club Providencia",
    status: "disponible",
    capacity: 15,
    reservation_type: "grupal",
    start_date: Date.today + 1.day,
    end_date: Date.today + 1.day,
    more_info: "30 minutos. Todos los días 21:00. Mat incluido.",
    host: hosts[1]
  },
  {
    name: "Calistenia Básica",
    description: "Entrenamiento con peso corporal: dominadas, fondos, planchas y progresiones.",
    price: 14000,
    location: "Parque Quinta Normal",
    status: "disponible",
    capacity: 15,
    reservation_type: "grupal",
    start_date: Date.today + 5.days,
    end_date: Date.today + 5.days,
    more_info: "Al aire libre. Barras del parque. Cancelación por lluvia.",
    host: hosts[2]
  },
  {
    name: "Ciclismo de Ruta Grupal",
    description: "Salida grupal en bicicleta de ruta. 40-60km según nivel del grupo.",
    price: 5000,
    location: "Salida desde Costanera Center",
    status: "disponible",
    capacity: 25,
    reservation_type: "grupal",
    start_date: Date.today + 6.days,
    end_date: Date.today + 6.days,
    more_info: "Bicicleta propia. Casco obligatorio. Nivel básico-intermedio. Domingo 8:00 AM.",
    host: hosts[2]
  },
  {
    name: "Aquagym",
    description: "Gimnasia acuática de bajo impacto. Ideal para todas las edades.",
    price: 13000,
    location: "Piscina Municipal Ñuñoa",
    status: "disponible",
    capacity: 20,
    reservation_type: "grupal",
    start_date: Date.today + 7.days,
    end_date: Date.today + 7.days,
    more_info: "Agua temperada. Música motivadora. Traje de baño y gorro requeridos.",
    host: hosts[1]
  },
  {
    name: "Entrenamiento Embarazadas",
    description: "Ejercicios seguros y efectivos para mujeres embarazadas. Fortalece y prepara para el parto.",
    price: 18000,
    location: "Wellness Center Vitacura",
    status: "disponible",
    capacity: 8,
    reservation_type: "grupal",
    start_date: Date.today + 8.days,
    end_date: Date.today + 8.days,
    more_info: "Autorización médica requerida. Segundo y tercer trimestre.",
    host: hosts[1]
  },
  {
    name: "Defensa Personal Femenina",
    description: "Técnicas prácticas de defensa personal para mujeres. Empoderamiento y seguridad.",
    price: 16000,
    location: "Fight Club Gym Independencia",
    status: "disponible",
    capacity: 15,
    reservation_type: "grupal",
    start_date: Date.today + 9.days,
    end_date: Date.today + 9.days,
    more_info: "Solo mujeres. Ambiente seguro y respetuoso. Ropa deportiva cómoda.",
    host: hosts[3]
  },
  {
    name: "Bailoterapia Mix",
    description: "Mezcla de ritmos: salsa, reggaeton, pop. Diversión y ejercicio cardiovascular.",
    price: 10000,
    location: "SmartFit Santiago Centro",
    status: "disponible",
    capacity: 35,
    reservation_type: "grupal",
    start_date: Date.today + 10.days,
    end_date: Date.today + 10.days,
    more_info: "Todos los niveles. Coreografías simples y repetitivas. Viernes 19:30.",
    host: hosts[1]
  },
  {
    name: "Escalada Indoor Principiantes",
    description: "Introducción a la escalada deportiva en muro artificial. Técnicas básicas y seguridad.",
    price: 24000,
    location: "Rocódromo Vertigo Las Condes",
    status: "disponible",
    capacity: 10,
    reservation_type: "grupal",
    start_date: Date.today + 11.days,
    end_date: Date.today + 11.days,
    more_info: "Equipamiento completo incluido. Instructor certificado. 2 horas.",
    host: hosts[2]
  }
]

# Crear reservas con imágenes
image_urls = {
  spinning: "https://images.unsplash.com/photo-1595078475328-1ab05d0a6a0e?auto=format&fit=crop&w=400",
  personal: "https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?auto=format&fit=crop&w=400",
  yoga: "https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?auto=format&fit=crop&w=400",
  bootcamp: "https://images.unsplash.com/photo-1518644730709-0835105d9daa?auto=format&fit=crop&w=400",
  pilates: "https://images.unsplash.com/photo-1518611012118-696072aa579a?auto=format&fit=crop&w=400",
  zumba: "https://images.unsplash.com/photo-1524594152303-9fd13543fe6e?auto=format&fit=crop&w=400",
  crossfit: "https://images.unsplash.com/photo-1541534741688-6078c6bfb5c5?auto=format&fit=crop&w=400",
  trx: "https://images.unsplash.com/photo-1532029837206-abbe2b7620e3?auto=format&fit=crop&w=400",
  boxeo: "https://images.unsplash.com/photo-1549719386-74dfcbf7dbed?auto=format&fit=crop&w=400",
  meditacion: "https://images.unsplash.com/photo-1506126613408-eca07ce68773?auto=format&fit=crop&w=400",
  natacion: "https://images.unsplash.com/photo-1560089168-6516081f5bf1?auto=format&fit=crop&w=400",
  running: "https://images.unsplash.com/photo-1552674605-db6ffd4facb5?auto=format&fit=crop&w=400",
  gym: "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?auto=format&fit=crop&w=400",
  default: "https://images.unsplash.com/photo-1517836357463-d25dfeac3438?auto=format&fit=crop&w=400"
}

reservations_data.each_with_index do |reservation_data, index|
  reservation = Reservation.create!(reservation_data)
  
  # Asignar imagen según el nombre de la reserva
  image_url = case reservation.name
  when /Spinning/i then image_urls[:spinning]
  when /Personal/i then image_urls[:personal]
  when /Yoga/i then image_urls[:yoga]
  when /Boot Camp|HIIT|Funcional/i then image_urls[:bootcamp]
  when /Pilates/i then image_urls[:pilates]
  when /Zumba|Bailo/i then image_urls[:zumba]
  when /CrossFit|WOD|Lifting/i then image_urls[:crossfit]
  when /TRX/i then image_urls[:trx]
  when /Boxeo|Defensa/i then image_urls[:boxeo]
  when /Meditación|Mindfulness/i then image_urls[:meditacion]
  when /Natación|Aqua/i then image_urls[:natacion]
  when /Running|Ciclismo/i then image_urls[:running]
  else image_urls[:default]
  end
  
  Image.create!(reservation: reservation, url: image_url)
  
  # Agregar 1-2 imágenes adicionales aleatoriamente para algunas reservas
  if index.even?
    Image.create!(reservation: reservation, url: image_urls[:gym])
  end
  
  puts "✓ Creada: #{reservation.name}"
end

# Crear algunas reviews de ejemplo
puts "\nCreando reviews..."
sample_reviews = [
  { rating: 5, description: "¡Excelente clase! El instructor fue muy atento y motivador." },
  { rating: 4, description: "Muy buena experiencia, lo recomiendo. Solo mejoraría la ventilación del lugar." },
  { rating: 5, description: "Superó mis expectativas. Volveré sin duda." },
  { rating: 3, description: "Estuvo bien, pero esperaba un poco más de intensidad." },
  { rating: 5, description: "Increíble! Me encantó la energía del grupo." },
  { rating: 4, description: "Buena relación calidad-precio. Instalaciones limpias." },
  { rating: 5, description: "El mejor entrenamiento que he tenido. Muy profesional." },
  { rating: 4, description: "Muy recomendable para principiantes." }
]

# Agregar reviews a algunas reservas
Reservation.all.sample(15).each do |reservation|
  rand(1..3).times do
    review_data = sample_reviews.sample
    Review.create!(
      reservation: reservation,
      user: users.sample,
      rating: review_data[:rating],
      description: review_data[:description]
    )
  end
end

puts "\n" + "="*50
puts "Seeds completados exitosamente!"
puts "="*50
puts "Hosts creados: #{Host.count}"
puts "Usuarios creados: #{User.count}"
puts "Reservas creadas: #{Reservation.count}"
puts "Imágenes creadas: #{Image.count}"
puts "Reviews creadas: #{Review.count}"
puts "="*50
