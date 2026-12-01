/** @vitest-environment jsdom */

import { render, screen } from "@testing-library/react";
import { beforeEach, describe, expect, it, vi } from "vitest";
import { AppRailProvider } from "@/hooks/context/app-rail-context";
import { TopNavigationRoot } from "./top-navigation-root";

vi.mock("next/navigation", () => ({
  useParams: () => ({ workspaceSlug: "personal" }),
  usePathname: () => "/personal",
}));
vi.mock("@syncturtle/i18n", () => ({
  useTranslation: () => ({ t: (key: string) => key }),
}));

describe("TopNavigationRoot", () => {
  beforeEach(() => window.localStorage.clear());

  it("renders the workspace switcher and centered search in the canvas bar without nested buttons", () => {
    const { container } = render(
      <AppRailProvider editionAvailable>
        <TopNavigationRoot />
      </AppRailProvider>
    );

    const topBar = container.firstElementChild;
    expect(topBar?.className).toContain("bg-canvas");
    expect(topBar?.className).toContain("min-h-[40px]");
    expect(screen.getByRole("button", { name: /Switch workspace/ })).toBeTruthy();
    expect(screen.getByRole("button", { name: "Inbox" })).toBeTruthy();
    expect(screen.getByPlaceholderText("Search commands...")).toBeTruthy();
    expect(container.querySelector("button button")).toBeNull();
    expect(container.querySelector('[role="button"] button')).toBeNull();
    expect(screen.queryByRole("button", { name: "Open app menu" })).toBeNull();
  });

  it("shows no restore UI in Community even when a collapsed preference is stored", () => {
    window.localStorage.setItem("APP_RAIL_COLLAPSED_personal", "true");
    render(
      <AppRailProvider editionAvailable={false}>
        <TopNavigationRoot />
      </AppRailProvider>
    );
    expect(screen.queryByRole("button", { name: "Open app menu" })).toBeNull();
  });
});
