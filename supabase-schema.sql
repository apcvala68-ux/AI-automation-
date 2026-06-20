-- =====================================================
-- DENTAL CLINIC AI AUTOMATION - SUPABASE SCHEMA
-- =====================================================
-- Run this SQL in your Supabase SQL Editor
-- =====================================================

-- 1. Patients table
CREATE TABLE patients (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  phone TEXT UNIQUE NOT NULL,
  email TEXT,
  is_returning BOOLEAN DEFAULT FALSE,
  total_appointments INTEGER DEFAULT 0,
  last_appointment_date TIMESTAMPTZ,
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. Appointments table
CREATE TABLE appointments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id UUID REFERENCES patients(id) ON DELETE CASCADE,
  service TEXT NOT NULL,
  doctor TEXT,
  appointment_date TIMESTAMPTZ NOT NULL,
  appointment_time TEXT,
  duration_minutes INTEGER DEFAULT 30,
  status TEXT DEFAULT 'confirmed', -- confirmed, cancelled, completed, no_show
  source TEXT DEFAULT 'whatsapp', -- whatsapp, phone, walk_in
  google_event_id TEXT,
  reminder_sent BOOLEAN DEFAULT FALSE,
  follow_up_sent BOOLEAN DEFAULT FALSE,
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. Conversations table (WhatsApp chat history)
CREATE TABLE conversations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id UUID REFERENCES patients(id) ON DELETE SET NULL,
  phone TEXT NOT NULL,
  message TEXT NOT NULL,
  direction TEXT NOT NULL, -- inbound (patient) or outbound (clinic)
  intent TEXT, -- booking, inquiry, emergency, follow_up
  sentiment TEXT, -- positive, neutral, negative
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4. Messages log (WhatsApp delivery tracking)
CREATE TABLE messages_log (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  phone TEXT NOT NULL,
  message TEXT NOT NULL,
  message_type TEXT DEFAULT 'text', -- text, template, image
  status TEXT DEFAULT 'sent', -- sent, delivered, read, failed
  error_message TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 5. Doctors table
CREATE TABLE doctors (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  specialization TEXT,
  google_calendar_id TEXT,
  working_hours JSONB DEFAULT '{"mon": "09:00-17:00", "tue": "09:00-17:00", "wed": "09:00-17:00", "thu": "09:00-17:00", "fri": "09:00-17:00"}',
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 6. Services table
CREATE TABLE services (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  description TEXT,
  duration_minutes INTEGER DEFAULT 30,
  price DECIMAL(10,2),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 7. Settings table (clinic configuration)
CREATE TABLE settings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  key TEXT UNIQUE NOT NULL,
  value JSONB NOT NULL,
  description TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- =====================================================
-- INDEXES
-- =====================================================

CREATE INDEX idx_appointments_date ON appointments(appointment_date);
CREATE INDEX idx_appointments_status ON appointments(status);
CREATE INDEX idx_appointments_patient ON appointments(patient_id);
CREATE INDEX idx_conversations_phone ON conversations(phone);
CREATE INDEX idx_conversations_created ON conversations(created_at);
CREATE INDEX idx_messages_log_phone ON messages_log(phone);

-- =====================================================
-- ROW LEVEL SECURITY (RLS)
-- =====================================================

ALTER TABLE patients ENABLE ROW LEVEL SECURITY;
ALTER TABLE appointments ENABLE ROW LEVEL SECURITY;
ALTER TABLE conversations ENABLE ROW LEVEL SECURITY;
ALTER TABLE messages_log ENABLE ROW LEVEL SECURITY;
ALTER TABLE doctors ENABLE ROW LEVEL SECURITY;
ALTER TABLE services ENABLE ROW LEVEL SECURITY;
ALTER TABLE settings ENABLE ROW LEVEL SECURITY;

-- Policies for service role (n8n will use service role key)
CREATE POLICY "Allow all for service role" ON patients FOR ALL USING (true);
CREATE POLICY "Allow all for service role" ON appointments FOR ALL USING (true);
CREATE POLICY "Allow all for service role" ON conversations FOR ALL USING (true);
CREATE POLICY "Allow all for service role" ON messages_log FOR ALL USING (true);
CREATE POLICY "Allow all for service role" ON doctors FOR ALL USING (true);
CREATE POLICY "Allow all for service role" ON services FOR ALL USING (true);
CREATE POLICY "Allow all for service role" ON settings FOR ALL USING (true);

-- =====================================================
-- FUNCTIONS (for updated_at trigger)
-- =====================================================

CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ language 'plpgsql';

-- Apply triggers
CREATE TRIGGER update_patients_updated_at BEFORE UPDATE ON patients
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_appointments_updated_at BEFORE UPDATE ON appointments
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_settings_updated_at BEFORE UPDATE ON settings
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- =====================================================
-- SEED DATA (Demo setup)
-- =====================================================

-- Insert sample doctors
INSERT INTO doctors (name, specialization, working_hours) VALUES
  ('Dr. Khalid Al-Harthi', 'General Dentistry', '{"mon": "09:00-17:00", "tue": "09:00-17:00", "wed": "09:00-17:00", "thu": "09:00-17:00", "fri": "09:00-13:00"}'),
  ('Dr. Sara Al-Busaidi', 'Orthodontics', '{"mon": "10:00-18:00", "tue": "10:00-18:00", "wed": "10:00-18:00", "thu": "10:00-18:00", "fri": "10:00-14:00"}');

-- Insert sample services
INSERT INTO services (name, description, duration_minutes, price) VALUES
  ('General Checkup', 'Routine dental examination', 30, 25.00),
  ('Teeth Cleaning', 'Professional dental cleaning', 45, 35.00),
  ('Root Canal', 'Root canal treatment', 90, 150.00),
  ('Teeth Whitening', 'Professional teeth whitening', 60, 120.00),
  ('Emergency', 'Emergency dental treatment', 30, 50.00),
  ('Consultation', 'Initial consultation', 20, 15.00);

-- Insert default settings
INSERT INTO settings (key, value, description) VALUES
  ('clinic_name', '"Bright Smile Dental Center"', 'Clinic display name'),
  ('clinic_phone', '"+968 2456 7890"', 'Clinic phone number'),
  ('clinic_address', '"Way 3021, Al Khuwair, Muscat, Oman"', 'Clinic address'),
  ('working_hours', '{"mon-fri": "09:00-17:00", "sat": "09:00-14:00", "sun": "closed"}', 'Working hours'),
  ('reminder_hours_before', '24', 'Hours before appointment to send reminder'),
  ('follow_up_hours_after', '48', 'Hours after appointment to send follow-up'),
  ('max_appointments_per_day', '20', 'Maximum appointments per day'),
  ('emergency_keywords', '["emergency", "pain", "urgent", "bleeding", "swollen", "child"]', 'Keywords that trigger emergency flow');

-- =====================================================
-- VIEWS (for quick reporting)
-- =====================================================

-- Today's appointments view
CREATE VIEW today_appointments AS
SELECT 
  a.id,
  p.name as patient_name,
  p.phone as patient_phone,
  a.service,
  a.doctor,
  a.appointment_time,
  a.status,
  a.source
FROM appointments a
JOIN patients p ON a.patient_id = p.id
WHERE DATE(a.appointment_date) = CURRENT_DATE
AND a.status = 'confirmed'
ORDER BY a.appointment_time;

-- Weekly summary view
CREATE VIEW weekly_summary AS
SELECT 
  DATE_TRUNC('day', created_at) as day,
  COUNT(*) as total_appointments,
  COUNT(CASE WHEN status = 'completed' THEN 1 END) as completed,
  COUNT(CASE WHEN status = 'cancelled' THEN 1 END) as cancelled,
  COUNT(CASE WHEN status = 'no_show' THEN 1 END) as no_shows
FROM appointments
WHERE created_at >= DATE_TRUNC('week', NOW())
GROUP BY DATE_TRUNC('day', created_at)
ORDER BY day;
