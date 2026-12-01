import type { IWorkspace } from "@syncturtle/types";

export const orderWorkspacesList = (workspace: IWorkspace[]): IWorkspace[] =>
  workspace.sort((a, b) => a.name.localeCompare(b.name));
