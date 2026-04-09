DROP DATABASE IF EXISTS sistema_medico;
CREATE DATABASE sistema_medico;
USE sistema_medico;


CREATE TABLE pacientes (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(120),
    apellidos VARCHAR(120),
    identidad VARCHAR(30),
    fecha_nacimiento DATE,
    sexo ENUM('M','F'),
    telefono VARCHAR(20),
    direccion TEXT,
    email VARCHAR(100),
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
    estado ENUM('activo','inactivo') DEFAULT 'activo'
);

CREATE TABLE especialidades (
    id_especialidad INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    descripcion TEXT,
    estado ENUM('activo','inactivo') DEFAULT 'activo'
);

CREATE TABLE medicos (
    id_medico INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(120),
    apellidos VARCHAR(120),
    telefono VARCHAR(20),
    email VARCHAR(100),
    id_especialidad INT,
    estado ENUM('activo','inactivo') DEFAULT 'activo',
    FOREIGN KEY (id_especialidad) REFERENCES especialidades(id_especialidad)
);

CREATE TABLE expedientes (
    id_expediente INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT,
    fecha_apertura DATE,
    observaciones TEXT,
    estado ENUM('activo','inactivo') DEFAULT 'activo',
    FOREIGN KEY (id_paciente) REFERENCES pacientes(id_paciente)
);

CREATE TABLE consultas (
    id_consulta INT AUTO_INCREMENT PRIMARY KEY,
    id_expediente INT,
    id_medico INT,
    fecha_consulta DATETIME,
    motivo_consulta TEXT,
    notas_medicas TEXT,
    estado ENUM('activo','inactivo') DEFAULT 'activo',
    FOREIGN KEY (id_expediente) REFERENCES expedientes(id_expediente),
    FOREIGN KEY (id_medico) REFERENCES medicos(id_medico)
);

CREATE TABLE diagnosticos (
    id_diagnostico INT AUTO_INCREMENT PRIMARY KEY,
    id_consulta INT,
    descripcion TEXT,
    tipo VARCHAR(100),
    estado ENUM('activo','inactivo') DEFAULT 'activo',
    FOREIGN KEY (id_consulta) REFERENCES consultas(id_consulta)
);

CREATE TABLE medicamentos (
    id_medicamento INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150),
    descripcion TEXT,
    presentacion VARCHAR(100),
    estado ENUM('activo','inactivo') DEFAULT 'activo'
);

CREATE TABLE recetas (
    id_receta INT AUTO_INCREMENT PRIMARY KEY,
    id_consulta INT,
    fecha DATE,
    indicaciones_generales TEXT,
    estado ENUM('activo','inactivo') DEFAULT 'activo',
    FOREIGN KEY (id_consulta) REFERENCES consultas(id_consulta)
);

CREATE TABLE detalle_receta (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_receta INT,
    id_medicamento INT,
    dosis VARCHAR(100),
    frecuencia VARCHAR(100),
    duracion VARCHAR(100),
    estado ENUM('activo','inactivo') DEFAULT 'activo',
    FOREIGN KEY (id_receta) REFERENCES recetas(id_receta),
    FOREIGN KEY (id_medicamento) REFERENCES medicamentos(id_medicamento)
);

CREATE TABLE laboratorios (
    id_laboratorio INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150),
    descripcion TEXT,
    estado ENUM('activo','inactivo') DEFAULT 'activo'
);

CREATE TABLE orden_laboratorio (
    id_orden INT AUTO_INCREMENT PRIMARY KEY,
    id_consulta INT,
    id_laboratorio INT,
    fecha_orden DATE,
    estado_orden ENUM('pendiente','en_proceso','completado'),
    estado ENUM('activo','inactivo') DEFAULT 'activo',
    FOREIGN KEY (id_consulta) REFERENCES consultas(id_consulta),
    FOREIGN KEY (id_laboratorio) REFERENCES laboratorios(id_laboratorio)
);

CREATE TABLE resultados_laboratorio (
    id_resultado INT AUTO_INCREMENT PRIMARY KEY,
    id_orden INT,
    resultado TEXT,
    fecha_resultado DATE,
    observaciones TEXT,
    estado ENUM('activo','inactivo') DEFAULT 'activo',
    FOREIGN KEY (id_orden) REFERENCES orden_laboratorio(id_orden)
);

-- ESPECIALIDADES
INSERT INTO especialidades (nombre, descripcion) VALUES
('Medicina General', 'Atención médica primaria y preventiva'),
('Pediatría', 'Atención de bebés, niños y adolescentes'),
('Cardiología', 'Enfermedades del corazón y sistema circulatorio'),
('Dermatología', 'Enfermedades de la piel, cabello y uñas'),
('Neurología', 'Trastornos del sistema nervioso'),
('Ginecología', 'Salud del sistema reproductor femenino'),
('Traumatología', 'Lesiones del sistema musculoesquelético'),
('Oftalmología', 'Enfermedades del ojo y la visión'),
('Otorrinolaringología', 'Enfermedades de oído, nariz y garganta'),
('Urología', 'Sistema urinario y reproductor masculino'),
('Psiquiatría', 'Trastornos mentales y de comportamiento'),
('Endocrinología', 'Trastornos hormonales y metabólicos'),
('Gastroenterología', 'Enfermedades del sistema digestivo'),
('Neumología', 'Enfermedades del sistema respiratorio'),
('Reumatología', 'Enfermedades de las articulaciones y tejidos'),
('Hematología', 'Enfermedades de la sangre'),
('Oncología', 'Diagnóstico y tratamiento del cáncer'),
('Nefrología', 'Enfermedades de los riñones'),
('Infectología', 'Enfermedades infecciosas y contagiosas'),
('Cirugía General', 'Procedimientos quirúrgicos generales');

-- LABORATORIOS
INSERT INTO laboratorios (nombre, descripcion) VALUES
('Lab Central', 'Exámenes de sangre y orina'),
('Imagenología', 'Rayos X y ultrasonidos'),
('Microbiología', 'Cultivos y análisis de bacterias'),
('Genética', 'Pruebas de ADN y marcadores genéticos'),
('Patología', 'Análisis de tejidos y biopsias'),
('Centro de Tomografía', 'TAC y escáneres 3D'),
('Resonancia Magnética Sur', 'Resonancias magnéticas de alta resolución'),
('Inmunología', 'Pruebas de alergias y anticuerpos'),
('Bioquímica Clínica', 'Perfil lipídico y hepático'),
('Citología', 'Papanicolaou y estudios celulares'),
('Endoscopias Norte', 'Endoscopias y colonoscopias'),
('CardioLab', 'Ecocardiogramas y Holter'),
('Mamografía Especializada', 'Detección temprana de cáncer de mama'),
('Densitometría Ósea', 'Análisis de osteoporosis'),
('NeuroLab', 'Electroencefalogramas'),
('Pruebas de Esfuerzo', 'Monitoreo cardíaco en actividad'),
('Lab Alergias', 'Pruebas cutáneas de sensibilidad'),
('Hemodiálisis', 'Pruebas pre y post diálisis'),
('Fertilidad Lab', 'Análisis de espermogramas y óvulos'),
('Toxicología', 'Detección de drogas y venenos');

-- MEDICAMENTOS
INSERT INTO medicamentos (nombre, descripcion, presentacion) VALUES
('Paracetamol', 'Analgésico y antipirético', 'Tabletas 500mg'),
('Amoxicilina', 'Antibiótico de amplio espectro', 'Cápsulas 500mg'),
('Loratadina', 'Antihistamínico para alergias', 'Tabletas 10mg'),
('Ibuprofeno', 'Antiinflamatorio no esteroideo', 'Tabletas 400mg'),
('Omeprazol', 'Protector gástrico', 'Cápsulas 20mg'),
('Losartan', 'Antihipertensivo', 'Tabletas 50mg'),
('Metformina', 'Control de glucosa en sangre', 'Tabletas 850mg'),
('Azitromicina', 'Antibiótico macrólido', 'Tabletas 500mg'),
('Cetirizina', 'Antihistamínico de segunda generación', 'Tabletas 10mg'),
('Salbutamol', 'Broncodilatador', 'Inhalador 100mcg/dosis'),
('Diclofenaco', 'Analgésico y antiinflamatorio', 'Inyección 75mg'),
('Aspirina', 'Analgésico y antiagregante plaquetario', 'Tabletas 100mg'),
('Clonazepam', 'Ansiolítico y anticonvulsivante', 'Tabletas 2mg'),
('Atorvastatina', 'Reductor de colesterol', 'Tabletas 20mg'),
('Levotiroxina', 'Hormona tiroidea', 'Tabletas 100mcg'),
('Ciprofloxacino', 'Antibiótico fluorquinolona', 'Tabletas 500mg'),
('Fluconazol', 'Antifúngico', 'Cápsulas 150mg'),
('Tramadol', 'Analgésico opioide débil', 'Cápsulas 50mg'),
('Prednisona', 'Corticosteroide', 'Tabletas 5mg'),
('Enalapril', 'Inhibidor de la ECA para hipertensión', 'Tabletas 20mg');

-- PACIENTES
INSERT INTO pacientes (nombres, apellidos, identidad, fecha_nacimiento, sexo, telefono, direccion, email) VALUES
('Carlos', 'Mejía', '0501-1990-12345', '1990-05-15', 'M', '9988-7766', 'Colonia Centro', 'carlos@email.com'),
('Ana', 'López', '0801-1985-54321', '1985-11-20', 'F', '8877-6655', 'Barrio Los Andes', 'ana@email.com'),
('Luis', 'García', '0101-1978-11223', '1978-03-10', 'M', '7766-5544', 'Residencial El Sauce', 'luis@email.com'),
('María', 'Fernández', '0502-1995-33445', '1995-08-25', 'F', '6655-4433', 'Colonia Kennedy', 'maria@email.com'),
('Jorge', 'Martínez', '0318-1980-55667', '1980-01-30', 'M', '5544-3322', 'Barrio Guamilito', 'jorge@email.com'),
('Laura', 'Pérez', '0601-2000-77889', '2000-12-05', 'F', '4433-2211', 'Residencial Plaza', 'laura@email.com'),
('Pedro', 'Sánchez', '0703-1965-99001', '1965-07-18', 'M', '3322-1100', 'Colonia Las Torres', 'pedro@email.com'),
('Sofía', 'Ramírez', '0801-1992-12121', '1992-04-22', 'F', '2211-0099', 'Lomas del Guijarro', 'sofia@email.com'),
('Miguel', 'Torres', '0501-1988-34343', '1988-09-14', 'M', '9900-8877', 'Barrio Cabañas', 'miguel@email.com'),
('Lucía', 'Flores', '0101-1975-56565', '1975-02-28', 'F', '8899-7766', 'Colonia Florencia', 'lucia@email.com'),
('José', 'Gómez', '0301-1998-78787', '1998-06-11', 'M', '7788-6655', 'Residencial Honduras', 'jose@email.com'),
('Elena', 'Díaz', '0601-1983-90909', '1983-10-09', 'F', '6677-5544', 'Barrio La Hoya', 'elena@email.com'),
('Raúl', 'Cruz', '0801-1970-13579', '1970-12-24', 'M', '5566-4433', 'Colonia Miramontes', 'raul@email.com'),
('Carmen', 'Morales', '0501-1993-24680', '1993-05-03', 'F', '4455-3322', 'Residencial San José', 'carmen@email.com'),
('David', 'Ortiz', '0101-1986-11222', '1986-08-17', 'M', '3344-2211', 'Colonia El Pedregal', 'david@email.com'),
('Patricia', 'Reyes', '0501-1979-33444', '1979-01-05', 'F', '2233-1100', 'Barrio Abajo', 'patricia@email.com'),
('Hugo', 'Mendoza', '0801-2005-55666', '2005-03-12', 'M', '9988-1122', 'Colonia 21 de Octubre', 'hugo@email.com'),
('Rosa', 'Castillo', '0601-1960-77888', '1960-11-30', 'F', '8877-2233', 'Residencial Tres Caminos', 'rosa@email.com'),
('Andrés', 'Jiménez', '0318-1991-99000', '1991-07-07', 'M', '7766-3344', 'Barrio Medina', 'andres@email.com'),
('Teresa', 'Herrera', '0501-1982-12312', '1982-09-29', 'F', '6655-4455', 'Colonia Trejo', 'teresa@email.com');

-- MÉDICOS
INSERT INTO medicos (nombres, apellidos, telefono, email, id_especialidad, estado) VALUES
('Roberto', 'Gómez', '9911-2233', 'rgomez@hospital.com', 1, 'activo'),
('Silvia', 'Pérez', '8822-3344', 'sperez@hospital.com', 2, 'activo'),
('Alberto', 'Ruiz', '7733-4455', 'aruiz@hospital.com', 3, 'activo'),
('Marta', 'Silva', '6644-5566', 'msilva@hospital.com', 4, 'activo'),
('Fernando', 'Rojas', '5555-6677', 'frojas@hospital.com', 5, 'activo'),
('Diana', 'Castro', '4466-7788', 'dcastro@hospital.com', 6, 'inactivo'),
('Javier', 'Ponce', '3377-8899', 'jponce@hospital.com', 7, 'activo'),
('Karla', 'Molina', '2288-9900', 'kmolina@hospital.com', 8, 'activo'),
('Víctor', 'Salinas', '9911-3355', 'vsalinas@hospital.com', 9, 'activo'),
('Lorena', 'Vargas', '8822-4466', 'lvargas@hospital.com', 10, 'activo'),
('Mario', 'Cordero', '7733-5577', 'mcordero@hospital.com', 11, 'activo'),
('Celia', 'Navarro', '6644-6688', 'cnavarro@hospital.com', 12, 'activo'),
('Óscar', 'Ramos', '5555-7799', 'oramos@hospital.com', 13, 'activo'),
('Brenda', 'Suárez', '4466-8800', 'bsuarez@hospital.com', 14, 'activo'),
('Diego', 'Blanco', '3377-9911', 'dblanco@hospital.com', 15, 'activo'),
('Natalia', 'Vega', '2288-0022', 'nvega@hospital.com', 16, 'activo'),
('Héctor', 'Iglesias', '9911-4466', 'higlesias@hospital.com', 17, 'activo'),
('Vanessa', 'Paz', '8822-5577', 'vpaz@hospital.com', 18, 'activo'),
('Ricardo', 'Lara', '7733-6688', 'rlara@hospital.com', 19, 'inactivo'),
('Gabriela', 'Méndez', '6644-7799', 'gmendez@hospital.com', 20, 'activo');

-- EXPEDIENTES
INSERT INTO expedientes (id_paciente, fecha_apertura, observaciones) VALUES
(1, '2023-01-10', 'Paciente sin antecedentes familiares graves.'),
(2, '2023-01-15', 'Paciente alérgica a la penicilina.'),
(3, '2023-02-05', 'Hipertensión controlada.'),
(4, '2023-02-20', 'Asma desde la infancia.'),
(5, '2023-03-12', 'Cirugía de apéndice en 2010.'),
(6, '2023-03-25', 'Sin observaciones relevantes.'),
(7, '2023-04-02', 'Diabetes Tipo 2.'),
(8, '2023-04-18', 'Embarazo de 12 semanas.'),
(9, '2023-05-10', 'Fractura de fémur en 2015.'),
(10, '2023-05-22', 'Miopía severa.'),
(11, '2023-06-08', 'Sin alergias conocidas.'),
(12, '2023-06-30', 'Cálculos renales recurrentes.'),
(13, '2023-07-14', 'Ansiedad generalizada.'),
(14, '2023-07-28', 'Hipotiroidismo.'),
(15, '2023-08-09', 'Gastritis crónica.'),
(16, '2023-08-21', 'Fumador activo (1 cajetilla/día).'),
(17, '2023-09-05', 'Artritis reumatoide.'),
(18, '2023-09-17', 'Anemia ferropénica en tratamiento.'),
(19, '2023-10-01', 'Sobreviviente de cáncer de colon.'),
(20, '2023-10-15', 'Insuficiencia renal leve.');

-- CONSULTAS
INSERT INTO consultas (id_expediente, id_medico, fecha_consulta, motivo_consulta, notas_medicas) VALUES
(1, 1, '2024-01-05 09:00:00', 'Dolor de cabeza y fiebre', 'Temperatura de 39°C. Cuadro viral.'),
(2, 6, '2024-01-06 10:30:00', 'Chequeo ginecológico', 'Todo en orden, papanicolau pendiente.'),
(3, 3, '2024-01-10 14:00:00', 'Palpitaciones', 'Presión arterial 140/90. Ajustar medicación.'),
(4, 14, '2024-01-12 11:15:00', 'Dificultad para respirar', 'Sibilancias presentes. Crisis asmática leve.'),
(5, 20, '2024-01-15 08:45:00', 'Dolor abdominal', 'Posible hernia umbilical.'),
(6, 4, '2024-01-18 16:00:00', 'Acné severo', 'Infección cutánea en mejillas.'),
(7, 12, '2024-01-20 09:30:00', 'Control de diabetes', 'Glucosa en 150 mg/dl en ayunas.'),
(8, 6, '2024-01-22 13:00:00', 'Control prenatal', 'Feto en buen estado, 140 lpm.'),
(9, 7, '2024-01-25 15:45:00', 'Dolor de rodilla', 'Desgaste de cartílago evidente.'),
(10, 8, '2024-01-28 10:00:00', 'Visión borrosa', 'Aumento de miopía, requiere nuevos lentes.'),
(11, 9, '2024-02-02 11:30:00', 'Dolor de garganta', 'Amígdalas inflamadas con placas de pus.'),
(12, 10, '2024-02-05 08:00:00', 'Dolor al orinar', 'Infección del tracto urinario.'),
(13, 11, '2024-02-08 17:00:00', 'Insomnio crónico', 'Episodios de estrés laboral crónico.'),
(14, 12, '2024-02-10 09:15:00', 'Fatiga extrema', 'TSH elevada. Ajustar levotiroxina.'),
(15, 13, '2024-02-14 14:30:00', 'Acidez estomacal', 'Reflujo gastroesofágico agudo.'),
(16, 14, '2024-02-16 10:45:00', 'Tos persistente', 'Bronquitis aguda, se recomienda dejar de fumar.'),
(17, 15, '2024-02-19 12:00:00', 'Dolor en manos', 'Inflamación articular leve en falanges.'),
(18, 16, '2024-02-21 16:30:00', 'Mareos y palidez', 'Niveles de hemoglobina bajos.'),
(19, 17, '2024-02-24 08:30:00', 'Chequeo oncológico', 'Marcadores tumorales negativos.'),
(20, 18, '2024-02-27 15:00:00', 'Edema en piernas', 'Retención de líquidos por falla renal.');

-- DIAGNÓSTICOS
INSERT INTO diagnosticos (id_consulta, descripcion, tipo) VALUES
(1, 'Faringoamigdalitis viral', 'Principal'),
(2, 'Paciente sana', 'Rutina'),
(3, 'Hipertensión arterial estadio 1', 'Crónico'),
(4, 'Crisis asmática leve', 'Principal'),
(5, 'Hernia umbilical no complicada', 'Principal'),
(6, 'Acné quístico', 'Dermatológico'),
(7, 'Diabetes Mellitus Tipo 2 descompensada', 'Crónico'),
(8, 'Embarazo normoevolutivo', 'Prenatal'),
(9, 'Osteoartritis de rodilla', 'Crónico'),
(10, 'Miopía progresiva', 'Oftalmológico'),
(11, 'Amigdalitis bacteriana', 'Principal'),
(12, 'Cistitis aguda', 'Principal'),
(13, 'Trastorno de ansiedad generalizada', 'Psiquiátrico'),
(14, 'Hipotiroidismo descontrolado', 'Endocrino'),
(15, 'Enfermedad por reflujo gastroesofágico (ERGE)', 'Gastrointestinal'),
(16, 'Bronquitis aguda', 'Respiratorio'),
(17, 'Brote de artritis reumatoide', 'Reumatológico'),
(18, 'Anemia ferropénica severa', 'Hematológico'),
(19, 'Remisión completa de carcinoma', 'Oncológico'),
(20, 'Insuficiencia renal crónica grado III', 'Renal');

-- RECETAS
INSERT INTO recetas (id_consulta, fecha, indicaciones_generales) VALUES
(1, '2024-01-05', 'Reposo por 3 días, hidratación abundante.'),
(2, '2024-01-06', 'Continuar con vitaminas prenatales si decide embarazo futuro.'),
(3, '2024-01-10', 'Dieta baja en sodio, ejercicio moderado.'),
(4, '2024-01-12', 'Evitar cambios bruscos de temperatura.'),
(5, '2024-01-15', 'No levantar objetos pesados. Programar cirugía.'),
(6, '2024-01-18', 'Lavar la cara dos veces al día con jabón neutro.'),
(7, '2024-01-20', 'Estricta dieta sin azúcares refinados.'),
(8, '2024-01-22', 'Tomar ácido fólico y hierro diario.'),
(9, '2024-01-25', 'Terapia física recomendada, evitar escaleras.'),
(10, '2024-01-28', 'Uso de lentes permanente para lectura y pantalla.'),
(11, '2024-02-02', 'Completar el ciclo de antibiótico sin interrupciones.'),
(12, '2024-02-05', 'Beber abundante jugo de arándano.'),
(13, '2024-02-08', 'Higiene del sueño, evitar pantallas antes de dormir.'),
(14, '2024-02-10', 'Tomar medicamento en ayunas 30 min antes de comer.'),
(15, '2024-02-14', 'Evitar irritantes, café y alcohol.'),
(16, '2024-02-16', 'Uso de mascarilla, evitar humo de tabaco.'),
(17, '2024-02-19', 'Aplicar compresas frías en caso de inflamación aguda.'),
(18, '2024-02-21', 'Aumentar ingesta de carnes rojas y espinaca.'),
(19, '2024-02-24', 'Próximo control en 6 meses.'),
(20, '2024-02-27', 'Restricción de líquidos según pauta médica.');

-- DETALLES DE RECETA
INSERT INTO detalle_receta (id_receta, id_medicamento, dosis, frecuencia, duracion) VALUES
(1, 1, '1 tableta', 'Cada 8 horas', '3 días'),
(2, 12, '1 tableta', 'Cada 24 horas', '30 días'),
(3, 6, '1 tableta', 'Cada 24 horas', 'Permanente'),
(4, 10, '2 disparos', 'Cada 6 horas', '5 días'),
(5, 11, '1 inyección', 'Dosis única', '1 día'),
(6, 16, '1 tableta', 'Cada 12 horas', '7 días'),
(7, 7, '1 tableta', 'Con la comida principal', 'Permanente'),
(8, 1, '1 tableta', 'Si hay dolor', 'Por razón necesaria'),
(9, 4, '1 tableta', 'Cada 8 horas', '5 días'),
(10, 1, '1 tableta', 'En caso de dolor ocular', '1 día'),
(11, 2, '1 cápsula', 'Cada 8 horas', '7 días'),
(12, 16, '1 tableta', 'Cada 12 horas', '5 días'),
(13, 13, '1/2 tableta', 'Por la noche', '14 días'),
(14, 15, '1 tableta', 'En ayunas', 'Permanente'),
(15, 5, '1 cápsula', 'En ayunas', '14 días'),
(16, 8, '1 tableta', 'Cada 24 horas', '3 días'),
(17, 19, '1 tableta', 'Cada 24 horas por la mañana', '10 días'),
(18, 12, '1 tableta', 'Después del almuerzo', '30 días'),
(19, 14, '1 tableta', 'Cada 24 horas', 'Permanente'),
(20, 20, '1 tableta', 'Cada 12 horas', 'Permanente');

-- ÓRDENES DE LABORATORIO 
INSERT INTO orden_laboratorio (id_consulta, id_laboratorio, fecha_orden, estado_orden) VALUES
(1, 1, '2024-01-05', 'completado'),
(2, 10, '2024-01-06', 'pendiente'),
(3, 12, '2024-01-10', 'completado'),
(4, 2, '2024-01-12', 'en_proceso'),
(5, 2, '2024-01-15', 'completado'),
(6, 3, '2024-01-18', 'completado'),
(7, 9, '2024-01-20', 'completado'),
(8, 2, '2024-01-22', 'pendiente'),
(9, 2, '2024-01-25', 'completado'),
(10, 1, '2024-01-28', 'en_proceso'),
(11, 3, '2024-02-02', 'completado'),
(12, 1, '2024-02-05', 'completado'),
(13, 9, '2024-02-08', 'completado'),
(14, 9, '2024-02-10', 'completado'),
(15, 11, '2024-02-14', 'pendiente'),
(16, 2, '2024-02-16', 'completado'),
(17, 1, '2024-02-19', 'en_proceso'),
(18, 1, '2024-02-21', 'completado'),
(19, 9, '2024-02-24', 'completado'),
(20, 1, '2024-02-27', 'completado');

-- RESULTADOS DE LABORATORIO
INSERT INTO resultados_laboratorio (id_orden, resultado, fecha_resultado, observaciones) VALUES
(1, 'Leucocitos 11,000 /ul. Hemoglobina 14 g/dl.', '2024-01-06', 'Ligera leucocitosis.'),
(2, 'Pendiente toma de muestra de citología.', NULL, 'Paciente reprogramó cita.'),
(3, 'Ecocardiograma normal. Fracción de eyección 60%.', '2024-01-11', 'Sin anomalías estructurales.'),
(4, 'Radiografía de tórax en proceso de lectura.', NULL, 'Se espera reporte del radiólogo.'),
(5, 'Ultrasonido abdominal muestra defecto herniario de 2cm.', '2024-01-16', 'Requiere valoración por cirugía general.'),
(6, 'Cultivo de secreción positivo para Propionibacterium acnes.', '2024-01-21', 'Sensible a tetraciclinas.'),
(7, 'Hemoglobina Glicosilada (HbA1c): 8.5%.', '2024-01-21', 'Control metabólico deficiente.'),
(8, 'Ultrasonido obstétrico pendiente.', NULL, 'Cita programada para próxima semana.'),
(9, 'Rayos X AP y Lateral de rodilla muestra disminución de espacio articular.', '2024-01-26', 'Signos de gonartrosis grado II.'),
(10, 'Perfil lipídico en proceso.', NULL, 'Muestra en centrifugado.'),
(11, 'Exudado faríngeo positivo para Streptococcus pyogenes.', '2024-02-04', 'Infección bacteriana confirmada.'),
(12, 'Examen General de Orina: Leucocitos >50 por campo, nitritos positivos.', '2024-02-06', 'Infección urinaria activa.'),
(13, 'Cortisol sérico AM elevado.', '2024-02-09', 'Consistente con estrés crónico.'),
(14, 'TSH: 8.2 mIU/L, T4 Libre: 0.8 ng/dL.', '2024-02-11', 'Hipotiroidismo descompensado.'),
(15, 'Endoscopia pendiente de realización.', NULL, 'Paciente requiere ayuno de 8 horas.'),
(16, 'Radiografía de tórax sin infiltrados ni consolidaciones.', '2024-02-17', 'Descartada neumonía.'),
(17, 'Factor Reumatoide y PCR en procesamiento.', NULL, 'Resultados esperados en 24 horas.'),
(18, 'Hemoglobina 9.0 g/dl, Ferritina 10 ng/mL.', '2024-02-22', 'Anemia microcítica hipocrómica.'),
(19, 'Antígeno Carcinoembrionario (CEA) normal.', '2024-02-25', 'Sin evidencia de actividad tumoral.'),
(20, 'Creatinina sérica 2.5 mg/dl, Tasa de filtración glomerular 35 ml/min.', '2024-02-28', 'Deterioro de la función renal.');

-- Ver pacientes activos
SELECT * FROM pacientes WHERE estado = 'activo';

-- Ver médicos activos y sus especialidades
SELECT m.nombres, m.apellidos, e.nombre AS especialidad 
FROM medicos m
INNER JOIN especialidades e ON m.id_especialidad = e.id_especialidad
WHERE m.estado = 'activo';

-- "Eliminar" al paciente con ID 5
UPDATE pacientes SET estado = 'inactivo' WHERE id_paciente = 5;

-- Desactivar el medicamento con ID 8
UPDATE medicamentos SET estado = 'inactivo' WHERE id_medicamento = 8;