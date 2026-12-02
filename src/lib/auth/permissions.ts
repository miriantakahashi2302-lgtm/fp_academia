/**
 * Matriz de capacidades por rol (capa de presentación y validación previa).
 * La autorización efectiva SIEMPRE la aplica la base de datos mediante RLS;
 * esta matriz evita mostrar acciones no permitidas y falla rápido en el servidor.
 */
export const TENANT_ROLES = ["company_admin", "hr_manager", "instructor", "supervisor", "learner", "auditor"] as const;
export type TenantRole = (typeof TENANT_ROLES)[number];

export const ROLE_LABELS: Record<TenantRole, string> = {
  company_admin: "Administrador de empresa",
  hr_manager: "Responsable de RRHH",
  instructor: "Instructor / creador de contenidos",
  supervisor: "Supervisor / jefe de sector",
  learner: "Funcionario",
  auditor: "Auditor",
};

export type Capability =
  | "branding.manage"
  | "employees.read"
  | "employees.manage"
  | "structure.manage"
  | "courses.author"
  | "courses.publish"
  | "library.activate"
  | "enrollments.manage"
  | "reports.read"
  | "team.read"
  | "certificates.manage"
  | "audit.read"
  | "ai.use"
  | "learning.self";

const MATRIX: Record<TenantRole, Capability[]> = {
  company_admin: [
    "branding.manage", "employees.read", "employees.manage", "structure.manage", "courses.author",
    "courses.publish", "library.activate", "enrollments.manage", "reports.read", "certificates.manage",
    "audit.read", "ai.use", "learning.self",
  ],
  hr_manager: [
    "employees.read", "employees.manage", "structure.manage", "enrollments.manage", "reports.read",
    "certificates.manage", "learning.self",
  ],
  instructor: ["courses.author", "ai.use", "learning.self"],
  supervisor: ["team.read", "reports.read", "learning.self"],
  learner: ["learning.self"],
  auditor: ["employees.read", "reports.read", "audit.read"],
};

export function can(roles: readonly TenantRole[], cap: Capability): boolean {
  return roles.some((r) => MATRIX[r]?.includes(cap));
}

export function capabilitiesOf(roles: readonly TenantRole[]): Set<Capability> {
  return new Set(roles.flatMap((r) => MATRIX[r] ?? []));
}
