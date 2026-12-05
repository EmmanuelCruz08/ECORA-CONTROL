-- ECORA CONTROL: agrega el tipo de movimiento que usa el módulo Finanzas.
-- Ejecutar una sola vez en Supabase > SQL Editor.
ALTER TABLE public.expenses
ADD COLUMN IF NOT EXISTS kind text;

-- Los registros existentes se consideran gastos para mantener el cálculo anterior.
UPDATE public.expenses
SET kind = 'expense'
WHERE kind IS NULL OR btrim(kind) = '';

ALTER TABLE public.expenses
ALTER COLUMN kind SET DEFAULT 'expense';

NOTIFY pgrst, 'reload schema';
