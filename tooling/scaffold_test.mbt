///|
test "scaffold project creates a small standalone starter" {
  let plan = @tooling.scaffold_project(
    name="starter",
    module_name="local/starter",
  )
  assert_eq(plan.name, "starter")
  assert_eq(plan.module_name, "local/starter")
  assert_eq(plan.files.length(), 17)
  assert_true(has_file(plan.files, "moon.mod"))
  assert_true(has_file(plan.files, "moon.pkg"))
  assert_true(has_file(plan.files, "cmd/main/moon.pkg"))
  assert_true(has_file(plan.files, "cmd/main/main.mbt"))
  assert_true(has_file(plan.files, "app.mbt"))
  assert_true(has_file(plan.files, "agent_feed.mbt"))
  assert_true(has_file(plan.files, "scene.mbt"))
  assert_true(has_file(plan.files, "updates.mbt"))
  assert_true(has_file(plan.files, "quality.mbt"))
  assert_true(has_file(plan.files, "wechat.mbt"))
  assert_true(has_file(plan.files, "app_test.mbt"))
  assert_true(has_file(plan.files, "README.mbt.md"))
  assert_true(has_file(plan.files, "README.md"))
  assert_true(has_file(plan.files, ".gitignore"))
  assert_true(has_file(plan.files, "scripts/ci.sh"))
  assert_true(has_file(plan.files, "scripts/validate_boundaries.sh"))
  assert_true(has_file(plan.files, ".github/workflows/ci.yml"))
  assert_eq(
    file_content(plan.files, "README.md"),
    file_content(plan.files, "README.mbt.md"),
  )
  assert_true(file_content(plan.files, ".gitignore").contains("_build/"))
  assert_true(file_content(plan.files, ".gitignore").contains(".mooncakes/"))
  assert_true(file_content(plan.files, "scripts/ci.sh").contains("set -eu"))
  assert_true(
    file_content(plan.files, "scripts/ci.sh").contains(
      "moon run cmd/main -- ci-plan --script --strict > _build/bunnia-ci.sh",
    ),
  )
  assert_true(
    file_content(plan.files, "scripts/ci.sh").contains("sh _build/bunnia-ci.sh"),
  )
  assert_true(
    file_content(plan.files, "scripts/validate_boundaries.sh").contains(
      "blocked_module=",
    ),
  )
  assert_true(
    file_content(plan.files, "scripts/validate_boundaries.sh").contains(
      "blocked product module",
    ),
  )
  assert_true(
    file_content(plan.files, "scripts/validate_boundaries.sh").contains(
      "starter must stay product-neutral",
    ),
  )
  assert_true(
    file_content(plan.files, "scripts/validate_boundaries.sh").contains(
      "boundary=ok",
    ),
  )
  assert_true(
    file_content(plan.files, ".github/workflows/ci.yml").contains(
      "name: Bunnia CI",
    ),
  )
  assert_true(
    file_content(plan.files, ".github/workflows/ci.yml").contains(
      "curl -fsSL https://cli.moonbitlang.com/install/unix.sh | bash",
    ),
  )
  assert_true(
    file_content(plan.files, ".github/workflows/ci.yml").contains(
      "run: sh scripts/ci.sh",
    ),
  )
  assert_true(
    file_content(plan.files, "moon.mod").contains("name = \"local/starter\""),
  )
  assert_true(
    file_content(plan.files, "moon.mod").contains("\"vectie/bunnia@0.1.0\""),
  )
  assert_true(
    file_content(plan.files, "moon.pkg").contains("\"vectie/bunnia\""),
  )
  assert_true(
    file_content(plan.files, "cmd/main/moon.pkg").contains(
      "\"local/starter\" @app",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/moon.pkg").contains("\"vectie/bunnia\""),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "starter_wechat_project",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains("write_text_file"),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains("strict_from_args"),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "ci_script_from_args",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains("command_from_args"),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "watch_once_from_args",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "watch_generated_output",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "command == \"watch\"",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains("return \"watch\""),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains("watch=once"),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains("watch=active"),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "childProcess.spawnSync(\"moon\", buildArgs",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "unknown_command_from_args",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "command_arg_is_ignored",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "item.has_suffix(\"/node\")",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains("print_help"),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "args.contains(\"help\") || args.contains(\"--help\") || args.contains(\"-h\")",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "snapshot_output_path_from_args",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains("print_ci_plan"),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains("print_ci_script"),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "print_platform_limits",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "platform_limits(target=target_from_args(@env.args()))",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains("target_from_args"),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "target_support_from_args",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "platform_target_support(target=target_from_args(args))",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "ensure_target_generator_available(target_support)",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "Bunnia starter CI plan diagnostics:",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains("generator_status="),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "inspection_gate.summary",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "profile_gate.summary",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "build --target \\{target_support.target} --out _build/wechat",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "step=limits command=moon run cmd/main -- limits --target \\{target_support.target}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "step=info command=moon info",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "step=fmt command=moon fmt",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "step=diff-check command=git diff --check -- .",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "step=diff-clean command=git diff --exit-code -- .",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "skip=diff-check reason=no-git-worktree",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "skip=diff-clean reason=no-git-worktree",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "let diagnostics = project.report.diagnostics.length()",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "let release = @app.release_readiness(project)",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "release.diagnostics.length()",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "println(release.summary)",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "Bunnia starter CI plan: steps=12 diagnostics=\\{diagnostics}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "step=boundary command=sh scripts/validate_boundaries.sh",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "println(\"sh scripts/validate_boundaries.sh\")",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains("#!/usr/bin/env sh"),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "Generated by Bunnia starter ci-plan --script.",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains("Bunnia starter CLI"),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "command=watch writes=_build/wechat options=--once",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "command=inspect writes=false",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "unsupported command=\\{unknown_command_from_args(@env.args())}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "moon run cmd/main -- build --target \\{target_support.target} --out _build/wechat\\{strict_flag}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "moon run cmd/main -- watch --target \\{target_support.target} --out _build/wechat-watch --once\\{strict_flag}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "step=watch-once command=moon run cmd/main -- watch --target \\{target_support.target} --out _build/wechat-watch --once\\{strict_flag}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "diagnostic=\\{item}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "route_diagnostic=\\{page.route}:\\{item}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "inspection_diagnostic=\\{item}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "profile_gate_diagnostic=\\{item}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "release_diagnostic=\\{item}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains("starter_snapshot"),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "print_inspect_result",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "update_ops=\\{page.update_operation_count}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "max_unwindowed_list_children=\\{inspection.max_unwindowed_list_child_count}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "max_unkeyed_list_children=\\{inspection.max_unkeyed_list_child_count}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "max_duplicate_list_keys=\\{inspection.max_duplicate_list_key_count}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "unwindowed_list_children=\\{page.unwindowed_list_child_count}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "unkeyed_list_children=\\{page.unkeyed_list_child_count}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "duplicate_list_keys=\\{page.duplicate_list_key_count}",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains("inspection_gate"),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "inspection_gate_diagnostics",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "profile_gate_diagnostics",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "build_failed=diagnostics",
    ),
  )
  assert_true(file_content(plan.files, "app.mbt").contains("pub fn view()"))
  assert_true(
    file_content(plan.files, "app.mbt").contains("starter_agent_feed"),
  )
  assert_true(
    file_content(plan.files, "agent_feed.mbt").contains("windowed_message_feed"),
  )
  assert_true(
    file_content(plan.files, "app.mbt").contains("surface_status_overlay"),
  )
  assert_true(file_content(plan.files, "scene.mbt").contains("starter_scene"))
  assert_true(file_content(plan.files, "scene.mbt").contains("bunnia.region"))
  assert_true(file_content(plan.files, "app.mbt").contains("static_scene_view"))
  assert_true(
    file_content(plan.files, "scene.mbt").contains("pub fn scene_render_plan()"),
  )
  assert_true(
    file_content(plan.files, "updates.mbt").contains("select_scene_marker"),
  )
  assert_true(
    file_content(plan.files, "updates.mbt").contains("select_scene_region"),
  )
  assert_true(
    file_content(plan.files, "app_test.mbt").contains("scene_region_count"),
  )
  assert_true(
    file_content(plan.files, "quality.mbt").contains("pub fn render_plan()"),
  )
  assert_true(
    file_content(plan.files, "quality.mbt").contains("strict_render_plan"),
  )
  assert_true(
    file_content(plan.files, "quality.mbt").contains("pub fn backend_plan()"),
  )
  assert_true(
    file_content(plan.files, "quality.mbt").contains("pub fn effect_plan()"),
  )
  assert_true(
    file_content(plan.files, "quality.mbt").contains("pub fn build_profile"),
  )
  assert_true(
    file_content(plan.files, "quality.mbt").contains(
      "pub fn project_inspection",
    ),
  )
  assert_true(
    file_content(plan.files, "quality.mbt").contains("pub fn inspection_gate"),
  )
  assert_true(
    file_content(plan.files, "quality.mbt").contains("pub fn profile_gate"),
  )
  assert_true(
    file_content(plan.files, "quality.mbt").contains("pub fn release_readiness"),
  )
  assert_true(
    file_content(plan.files, "quality.mbt").contains("release_readiness_report"),
  )
  assert_true(
    file_content(plan.files, "quality.mbt").contains(
      "render_budget_for_profile",
    ),
  )
  assert_true(
    file_content(plan.files, "wechat.mbt").contains("starter_wechat_project"),
  )
  assert_true(
    file_content(plan.files, "wechat.mbt").contains("starter_backend_contract"),
  )
  assert_true(
    file_content(plan.files, "wechat.mbt").contains("agent_message_endpoint"),
  )
  assert_true(
    file_content(plan.files, "wechat.mbt").contains(
      "generate_wechat_project_with_runtime_and_budget_and_backend",
    ),
  )
  assert_true(
    file_content(plan.files, "app_test.mbt").contains("strict_render_plan"),
  )
  assert_true(
    file_content(plan.files, "app_test.mbt").contains("starter updates"),
  )
  assert_true(
    file_content(plan.files, "app_test.mbt").contains("clean wechat output"),
  )
  assert_true(
    file_content(plan.files, "app_test.mbt").contains("backend_event_count"),
  )
  assert_true(
    file_content(plan.files, "app_test.mbt").contains("inspection_gate"),
  )
  assert_true(file_content(plan.files, "app_test.mbt").contains("profile_gate"))
  assert_true(
    file_content(plan.files, "app_test.mbt").contains(
      "release_readiness(project).status",
    ),
  )
  assert_true(
    file_content(plan.files, "updates.mbt").contains(
      "append_stream_chunk_delta",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains("starter tests"),
  )
  assert_true(file_content(plan.files, "README.mbt.md").contains("## Files"))
  assert_true(file_content(plan.files, "README.mbt.md").contains("## Workflow"))
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "`app.mbt` owns the page view",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "`agent_feed.mbt` keeps the first agentic surface windowed and keyed",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "`scene.mbt` owns the static map scene",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "`updates.mbt` owns bounded patch plans",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "`quality.mbt` owns render, backend, inspection, profile, and release-readiness gates",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "release-readiness report",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "`wechat.mbt` is the only starter app file that generates WeChat output",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains("inspection gates"),
  )
  assert_true(file_content(plan.files, "README.mbt.md").contains("inspect"))
  assert_true(file_content(plan.files, "README.mbt.md").contains("snapshot"))
  assert_true(file_content(plan.files, "README.mbt.md").contains("ci-plan"))
  assert_true(
    file_content(plan.files, "README.mbt.md").contains("ci-plan --script"),
  )
  assert_true(file_content(plan.files, "README.mbt.md").contains("help"))
  assert_true(
    file_content(plan.files, "README.mbt.md").contains("limits --target wechat"),
  )
  assert_true(file_content(plan.files, "README.mbt.md").contains("moon info"))
  assert_true(file_content(plan.files, "README.mbt.md").contains("moon fmt"))
  assert_true(
    file_content(plan.files, "README.mbt.md").contains("git diff --check -- ."),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "git diff --exit-code -- .",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains("sh scripts/ci.sh"),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "sh scripts/validate_boundaries.sh",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      ".github/workflows/ci.yml",
    ),
  )
  assert_true(file_content(plan.files, "README.mbt.md").contains("--strict"))
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "build --target wechat --out _build/wechat",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "watch --target wechat --out _build/wechat-watch --once --strict",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "watch --target wechat --out _build/wechat-watch --strict",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "`inspect` is the no-write route, backend, map, file pressure, and release-readiness report",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "`snapshot` writes a deterministic review artifact",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "`limits --target wechat` prints the active component mapping",
    ),
  )
  assert_true(
    file_content(plan.files, "cmd/main/main.mbt").contains(
      "platform_api=\\{item.platform_api}",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "generic mini-app generator status",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "generic build, inspect, snapshot, and watch paths are available",
    ),
  )
  assert_true(
    file_content(plan.files, "README.mbt.md").contains(
      "release-readiness preflight",
    ),
  )
  assert_true(plan.summary.contains("files=17"))
}

///|
test "scaffold project defaults module name from app name" {
  let plan = @tooling.scaffold_project(name="demo_app")
  assert_eq(plan.module_name, "local/demo_app")
}

///|
fn has_file(files : Array[@tooling.ScaffoldFile], path : String) -> Bool {
  for item in files {
    if item.path == path {
      return true
    }
  }
  false
}

///|
fn file_content(files : Array[@tooling.ScaffoldFile], path : String) -> String {
  for item in files {
    if item.path == path {
      return item.content
    }
  }
  ""
}
