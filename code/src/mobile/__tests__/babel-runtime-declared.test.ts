/**
 * Regression contract: `@babel/runtime` must be a declared dependency of the mobile package.
 *
 * Root cause (MAP-BUN-TOPOLOGY tracer run 4, 24/12/2026): babel-preset-expo enables
 * `@babel/plugin-transform-runtime`, so every transformed app file (`lib/invariant.ts`, for
 * one) gains bare requires such as `require("@babel/runtime/helpers/interopRequireDefault")`,
 * resolved from this package. The preset lists `@babel/runtime` only as an OPTIONAL peer, and
 * this package.json did not declare it. Under pnpm it was reachable anyway, because pnpm's
 * generated `.bin/jest` shim exports NODE_PATH including the hidden hoist
 * (`node_modules/.pnpm/node_modules`). Run Jest without that shim — directly through Node, or
 * under Bun, which writes no such shim — and every suite fails with "Cannot find module
 * '@babel/runtime/helpers/interopRequireDefault'". A phantom dependency masked by NODE_PATH.
 *
 * Why a manifest contract and not a resolution test: Jest's resolver and Node's createRequire
 * both honour NODE_PATH, so "can @babel/runtime be resolved?" answers yes under the very shim
 * that hides the defect. Only the declaration itself is independent of the package manager.
 */

type Manifest = {
  dependencies?: Record<string, string>;
  devDependencies?: Record<string, string>;
  peerDependencies?: Record<string, string>;
};

type Version = { major: number; minor: number; patch: number };

const RUNTIME = "@babel/runtime";

// The mobile tree ships no @types/node, so the two Node facilities used here are typed locally
// rather than adding a dependency for a single test.
type Resolver = { resolve(id: string): string };
type NodeModule = { createRequire(from: string): Resolver };

function readManifest(path: string): Manifest {
  return jest.requireActual<Manifest>(path);
}

/**
 * The lower bound of a caret, tilde or exact range (`^7.20.0`, `~7.29.2`, `7.29.2`). Anything
 * else returns null, so a range this check cannot reason about fails loudly rather than passing.
 */
function lowerBound(range: string): { operator: string; version: Version } | null {
  const match = /^\s*([\^~]?)(\d+)\.(\d+)\.(\d+)\s*$/.exec(range);
  if (match === null) return null;
  const [, operator = "", major = "", minor = "", patch = ""] = match;
  return {
    operator,
    version: { major: Number(major), minor: Number(minor), patch: Number(patch) },
  };
}

function atLeast(a: Version, b: Version): boolean {
  if (a.major !== b.major) return a.major > b.major;
  if (a.minor !== b.minor) return a.minor > b.minor;
  return a.patch >= b.patch;
}

const mobileManifest = readManifest("../package.json");

// babel-preset-expo is not a direct dependency here; it reaches the transform through expo,
// so its manifest is located from expo's own package directory.
const { createRequire } = jest.requireActual<NodeModule>("module");
const fromExpo = createRequire((require as unknown as Resolver).resolve("expo/package.json"));
const presetManifest = readManifest(fromExpo.resolve("babel-preset-expo/package.json"));

describe("@babel/runtime declaration", () => {
  const declared =
    mobileManifest.dependencies?.[RUNTIME] ?? mobileManifest.devDependencies?.[RUNTIME];

  it("is declared in dependencies or devDependencies of code/src/mobile/package.json", () => {
    expect(declared).toEqual(expect.any(String));
  });

  it("declares a range satisfying babel-preset-expo's peer range", () => {
    const peerRange = presetManifest.peerDependencies?.[RUNTIME];
    expect(peerRange).toEqual(expect.any(String));

    const peer = lowerBound(peerRange as string);
    // Only a caret peer is reasoned about; if the preset changes its range shape, revisit here.
    expect(peer?.operator).toBe("^");

    const ours = lowerBound(declared ?? "");
    expect(ours).not.toBeNull();
    if (peer === null || ours === null) return;

    // Inside the peer's caret: same major, and a floor at or above the peer's floor.
    expect(ours.version.major).toBe(peer.version.major);
    expect(atLeast(ours.version, peer.version)).toBe(true);
  });
});
