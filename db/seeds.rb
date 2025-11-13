# Limpiar datos existentes (opcional, comentar si no quieres borrar)
puts "Limpiando base de datos..."
Review.destroy_all
Image.destroy_all
Reservation.destroy_all
Host.destroy_all
User.destroy_all

puts "Creando SuperAdmin..."
SuperAdmin.create!(
  email: "admin@gmail.com",
  password: "123456"
)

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
