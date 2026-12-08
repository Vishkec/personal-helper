import { createClient } from '@supabase/supabase-js'

const url = import.meta.env.VITE_SUPABASE_URL
const key = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY

// The app remains usable locally until these two public values are configured.
export const supabase = url && key ? createClient(url, key) : null
