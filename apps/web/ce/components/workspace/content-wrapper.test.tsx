/** @vitest-environment jsdom */

import { render, screen } from "@testing-library/react";
import { beforeEach, describe, expect, it, vi } from "vitest";
import { AppRailProvider } from "@/hooks/context/app-rail-context";
import { WorkspaceContentWrapper } from "./content-wrapper";

vi.mock("next/navigation", () => ({
  useParams: () => ({ workspaceSlug: "personal" }),
  usePathname: () => "/personal",
}));
vi.mock("@syncturtle/i18n", () => ({
  useTranslation: () => ({ t: (key: string) => key }),
}));

const renderShell = (editionAvailable: boolean) =>
  render(
    <AppRailProvider editionAvailable={editionAvailable}>
      <WorkspaceContentWrapper>
        <main>Workspace content</main>
      </WorkspaceContentWrapper>
    </AppRailProvider>
  );

beforeEach(() => window.localStorage.clear());

describe("WorkspaceContentWrapper", () => {
  it("renders neither rail nor restore menu when the edition lacks App Rail", () => {
    renderShell(false);
    expect(screen.queryByTestId("app-rail")).toBeNull();
    expect(screen.queryByRole("button", { name: "Open app menu" })).toBeNull();
    expect(screen.getByTestId("workspace-content-inset").className).toContain("pl-2");
  });
});
