/*
  # Create Compositions Table

  1. New Tables
    - `compositions`
      - `id` (uuid, primary key)
      - `user_id` (uuid, foreign key to auth.users)
      - `name` (text, composition name)
      - `data` (jsonb, stores the full composition data)
      - `created_at` (timestamptz)
      - `updated_at` (timestamptz)
  
  2. Security
    - Enable RLS on `compositions` table
    - Add policy for users to read their own compositions
    - Add policy for users to insert their own compositions
    - Add policy for users to update their own compositions
    - Add policy for users to delete their own compositions
*/

CREATE TABLE IF NOT EXISTS compositions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  name text NOT NULL,
  data jsonb NOT NULL DEFAULT '{}'::jsonb,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE compositions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can read own compositions"
  ON compositions
  FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own compositions"
  ON compositions
  FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own compositions"
  ON compositions
  FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own compositions"
  ON compositions
  FOR DELETE
  TO authenticated
  USING (auth.uid() = user_id);

CREATE INDEX IF NOT EXISTS compositions_user_id_idx ON compositions(user_id);
CREATE INDEX IF NOT EXISTS compositions_created_at_idx ON compositions(created_at DESC);
