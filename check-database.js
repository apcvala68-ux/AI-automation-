const { createClient } = require('@supabase/supabase-js');

const supabaseUrl = 'https://rhgbvocauyxjrwhizask.supabase.co';
const supabaseKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJoZ2J2b2NhdXl4anJ3aGl6YXNrIiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc4MTk2Mjg0MSwiZXhwIjoyMDk3NTM4ODQxfQ.p30F9SgcG5B3FdcBRc2KQSxYogixx6TsG65Ow2FOySs';

const supabase = createClient(supabaseUrl, supabaseKey);

async function checkTables() {
  console.log('Checking Supabase database...\n');

  // Check patients table
  const { data: patients, error: e1 } = await supabase.from('patients').select('*').limit(1);
  console.log(`patients: ${e1 ? '❌ ' + e1.message : '✅ exists'}`);

  // Check appointments table
  const { data: appointments, error: e2 } = await supabase.from('appointments').select('*').limit(1);
  console.log(`appointments: ${e2 ? '❌ ' + e2.message : '✅ exists'}`);

  // Check conversations table
  const { data: conversations, error: e3 } = await supabase.from('conversations').select('*').limit(1);
  console.log(`conversations: ${e3 ? '❌ ' + e3.message : '✅ exists'}`);

  // Check messages_log table
  const { data: messages_log, error: e4 } = await supabase.from('messages_log').select('*').limit(1);
  console.log(`messages_log: ${e4 ? '❌ ' + e4.message : '✅ exists'}`);

  // Check doctors table
  const { data: doctors, error: e5 } = await supabase.from('doctors').select('*');
  console.log(`doctors: ${e5 ? '❌ ' + e5.message : '✅ exists (' + (doctors?.length || 0) + ' rows)'}`);

  // Check services table
  const { data: services, error: e6 } = await supabase.from('services').select('*');
  console.log(`services: ${e6 ? '❌ ' + e6.message : '✅ exists (' + (services?.length || 0) + ' rows)'}`);

  // Check settings table
  const { data: settings, error: e7 } = await supabase.from('settings').select('*');
  console.log(`settings: ${e7 ? '❌ ' + e7.message : '✅ exists (' + (settings?.length || 0) + ' rows)'}`);

  // Show seed data
  if (doctors && doctors.length > 0) {
    console.log('\nDoctors:');
    doctors.forEach(d => console.log(`  - ${d.name} (${d.specialization})`));
  }

  if (services && services.length > 0) {
    console.log('\nServices:');
    services.forEach(s => console.log(`  - ${s.name}: OMR ${s.price}`));
  }

  if (settings && settings.length > 0) {
    console.log('\nSettings:');
    settings.forEach(s => console.log(`  - ${s.key}: ${JSON.stringify(s.value)}`));
  }
}

checkTables().catch(console.error);
