"use server";
import { z } from "zod";
import { createClient } from "@/lib/supabase/server";

export type SubmitResult = {
  error?: string;
  score?: number; passed?: boolean; passing_score?: number; attempt?: number; max_attempts?: number;
  certificate_code?: string | null;
  feedback?: Record<string, { correct: boolean; correct_option?: number; explanation?: string }>;
};

export async function submitAssessment(assessmentId: string, answers: Record<string, number>): Promise<SubmitResult> {
  const parsed = z.object({ id: z.string().uuid(), answers: z.record(z.string().uuid(), z.number().int().min(0).max(5)) })
    .safeParse({ id: assessmentId, answers });
  if (!parsed.success) return { error: "Respuestas inválidas" };
  const supabase = await createClient();
  const { data, error } = await supabase.rpc("submit_assessment", { p_assessment: parsed.data.id, p_answers: parsed.data.answers });
  if (error) return { error: error.message };
  return data as SubmitResult;
}
