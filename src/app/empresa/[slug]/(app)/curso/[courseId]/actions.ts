"use server";
import { revalidatePath } from "next/cache";
import { z } from "zod";
import { createClient } from "@/lib/supabase/server";

export async function completeLesson(slug: string, courseId: string, lessonId: string) {
  z.string().uuid().parse(lessonId);
  const supabase = await createClient();
  const { error } = await supabase.rpc("complete_lesson", { p_lesson: lessonId });
  if (error) return { error: error.message };
  revalidatePath(`/empresa/${slug}/curso/${courseId}`);
  return { ok: true };
}
