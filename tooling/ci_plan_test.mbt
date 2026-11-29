///|
test "ci plan lists active checks and generator snapshots" {
  let plan = @tooling.ci_plan()
  assert_eq(plan.target, "wechat")
  assert_eq(plan.target_known, true)
  assert_eq(plan.target_generator_status_id, "available")
  assert_eq(plan.target_generator_available, true)
  assert_eq(plan.budget_profile, "tight")
  assert_eq(plan.render_budget_profile, "tight")
  assert_eq(plan.inspection_max_route_risk_score, 50000)
  assert_eq(plan.inspection_max_update_payload_bytes, 1024)
  assert_eq(plan.inspection_max_update_operations, 16)
  assert_eq(plan.inspection_max_unwindowed_list_children, 16)
  assert_eq(plan.inspection_max_unkeyed_list_children, 0)
  assert_eq(plan.inspection_max_duplicate_list_keys, 0)
  assert_eq(plan.inspection_max_backend_events, 16)
  assert_eq(plan.inspection_max_backend_streams, 4)
  assert_eq(plan.inspection_max_backend_reviews, 8)
  assert_eq(plan.inspection_max_backend_cancels, 8)
  assert_eq(plan.inspection_max_backend_retries, 8)
  assert_eq(plan.inspection_max_scene_assets, 16)
  assert_eq(plan.inspection_max_scene_remote_assets, 4)
  assert_eq(plan.inspection_max_scene_package_bytes, 256 * 1024)
  assert_eq(plan.profile_max_communication_unresolved_reviews, 8)
  assert_eq(plan.profile_max_route_diagnostic_routes, 0)
  assert_eq(plan.profile_max_route_diagnostics, 0)
  assert_eq(plan.profile_max_unwindowed_list_children, 16)
  assert_eq(plan.profile_max_unkeyed_list_children, 0)
  assert_eq(plan.profile_max_duplicate_list_keys, 0)
  assert_eq(plan.profile_max_tool_result_missing_acks, 0)
  assert_eq(plan.profile_max_agent_duplicate_stream_chunks, 0)
  assert_eq(plan.profile_max_snapshot_full_replaces, 0)
  assert_eq(plan.profile_max_scene_thread_orphans, 0)
  assert_eq(plan.profile_max_scene_camera_clamped, 0)
  assert_eq(plan.profile_max_scene_surface_fallbacks, 0)
  assert_eq(plan.profile_max_scene_insecure_remote_assets, 0)
  assert_eq(plan.profile_max_scene_unapproved_remote_assets, 0)
  assert_eq(plan.profile_max_scene_deferred_assets, 0)
  assert_eq(plan.profile_max_scene_quality_issues, 0)
  assert_eq(plan.profile_max_degraded_scenes, 0)
  assert_eq(plan.examples.length(), 1)
  assert_eq(plan.step_count, 13)
  assert_eq(plan.diagnostics.length(), 0)
  assert_eq(plan.steps[0].name, "check")
  assert_eq(plan.steps[0].command, "moon check")
  assert_eq(plan.steps[1].command, "moon test")
  assert_eq(plan.steps[2].command, "moon info")
  assert_eq(plan.steps[3].command, "moon fmt")
  assert_eq(plan.steps[5].command, "git diff --exit-code")
  assert_eq(
    plan.steps[7].command,
    "moon run cmd/main -- limits --target wechat",
  )
  assert_eq(plan.steps[6].name, "boundary")
  assert_eq(plan.steps[6].command, "sh scripts/validate_boundaries.sh")
  assert_true(plan.steps[8].command.contains("inspect --target wechat"))
  assert_true(plan.steps[8].command.contains("--budget tight"))
  assert_true(plan.steps[8].command.contains("--render-budget tight"))
  assert_true(plan.steps[9].command.contains("--example agent_map"))
  assert_eq(plan.steps[10].name, "watch-once-agent_map")
  assert_true(plan.steps[10].command.contains("watch --target wechat"))
  assert_true(plan.steps[10].command.contains("--once"))
  assert_true(plan.steps[10].command.contains("--budget tight"))
  assert_true(plan.steps[11].command.contains("agent_map.snapshot.txt"))
  assert_true(plan.steps[11].command.contains("--render-budget tight"))
  assert_eq(plan.steps[11].name, "snapshot-agent_map")
  assert_eq(plan.steps[11].command.contains("wenyu_overview"), false)
  assert_eq(plan.steps[12].name, "scaffold-smoke")
  assert_eq(plan.steps[12].command, "sh scripts/scaffold_smoke.sh")
  assert_eq(plan.summary.contains("wenyu_overview"), false)
  assert_true(plan.summary.contains("examples=1"))
  assert_true(plan.summary.contains("target_generator_status=available"))
  assert_true(plan.summary.contains("target_generator=true"))
  assert_true(plan.summary.contains("render_budget=tight"))
  assert_true(plan.summary.contains("inspection_max_route_risk=50000"))
  assert_true(plan.summary.contains("inspection_max_update_payload=1024"))
  assert_true(plan.summary.contains("inspection_max_update_ops=16"))
  assert_true(
    plan.summary.contains("inspection_max_unwindowed_list_children=16"),
  )
  assert_true(plan.summary.contains("inspection_max_unkeyed_list_children=0"))
  assert_true(plan.summary.contains("inspection_max_duplicate_list_keys=0"))
  assert_true(plan.summary.contains("inspection_max_backend_events=16"))
  assert_true(plan.summary.contains("inspection_max_backend_cancels=8"))
  assert_true(plan.summary.contains("inspection_max_backend_retries=8"))
  assert_true(plan.summary.contains("inspection_max_scene_assets=16"))
  assert_true(
    plan.summary.contains("inspection_max_scene_package_bytes=262144"),
  )
  assert_true(
    plan.summary.contains("profile_max_communication_unresolved_reviews=8"),
  )
  assert_true(plan.summary.contains("profile_max_route_diagnostic_routes=0"))
  assert_true(plan.summary.contains("profile_max_route_diagnostics=0"))
  assert_true(plan.summary.contains("profile_max_unwindowed_list_children=16"))
  assert_true(plan.summary.contains("profile_max_unkeyed_list_children=0"))
  assert_true(plan.summary.contains("profile_max_duplicate_list_keys=0"))
  assert_true(plan.summary.contains("profile_max_tool_result_missing_acks=0"))
  assert_true(plan.summary.contains("profile_max_snapshot_full_replaces=0"))
  assert_true(plan.summary.contains("profile_max_scene_surface_fallbacks=0"))
  assert_true(
    plan.summary.contains("profile_max_scene_insecure_remote_assets=0"),
  )
  assert_true(
    plan.summary.contains("profile_max_scene_unapproved_remote_assets=0"),
  )
  assert_true(plan.summary.contains("profile_max_scene_deferred_assets=0"))
  assert_true(plan.summary.contains("profile_max_scene_quality_issues=0"))
  assert_true(plan.summary.contains("diagnostics=0"))
  assert_true(plan.summary.contains("steps=13"))
  assert_true(plan.inspection_gate_summary.contains("budget=tight"))
  assert_true(plan.inspection_gate_summary.contains("max_route_risk=50000"))
  assert_true(plan.inspection_gate_summary.contains("max_update_payload=1024"))
  assert_true(plan.inspection_gate_summary.contains("max_update_ops=16"))
  assert_true(
    plan.inspection_gate_summary.contains("max_unwindowed_list_children=16"),
  )
  assert_true(
    plan.inspection_gate_summary.contains("max_unkeyed_list_children=0"),
  )
  assert_true(
    plan.inspection_gate_summary.contains("max_duplicate_list_keys=0"),
  )
  assert_true(plan.inspection_gate_summary.contains("max_backend_streams=4"))
  assert_true(plan.profile_gate_summary.contains("budget=tight"))
  assert_true(
    plan.profile_gate_summary.contains("max_route_diagnostic_routes=0"),
  )
  assert_true(plan.profile_gate_summary.contains("max_route_diagnostics=0"))
  assert_true(
    plan.profile_gate_summary.contains("max_unwindowed_list_children=16"),
  )
  assert_true(plan.profile_gate_summary.contains("max_unkeyed_list_children=0"))
  assert_true(plan.profile_gate_summary.contains("max_duplicate_list_keys=0"))
  assert_true(
    plan.profile_gate_summary.contains("max_communication_unresolved_reviews=8"),
  )
  assert_true(
    plan.profile_gate_summary.contains("max_tool_result_missing_acks=0"),
  )
  assert_true(
    plan.profile_gate_summary.contains("max_snapshot_full_replaces=0"),
  )
  assert_true(
    plan.profile_gate_summary.contains("max_scene_surface_fallbacks=0"),
  )
  assert_true(
    plan.profile_gate_summary.contains("max_scene_insecure_remote_assets=0"),
  )
  assert_true(
    plan.profile_gate_summary.contains("max_scene_unapproved_remote_assets=0"),
  )
  assert_true(plan.profile_gate_summary.contains("max_scene_deferred_assets=0"))
}

///|
test "ci plan can target one example and custom budgets" {
  let plan = @tooling.ci_plan(
    target="wechat",
    budget_profile="tiny",
    render_budget_profile="tight",
    examples=["agent_map"],
    snapshot_dir="/tmp/bunnia-ci",
  )
  assert_eq(plan.step_count, 13)
  assert_eq(plan.target_generator_status_id, "available")
  assert_eq(plan.target_generator_available, true)
  assert_eq(plan.examples.length(), 1)
  assert_eq(plan.diagnostics.length(), 0)
  assert_eq(plan.inspection_max_route_risk_score, 1000)
  assert_eq(plan.inspection_max_update_payload_bytes, 0)
  assert_eq(plan.inspection_max_update_operations, 0)
  assert_eq(plan.inspection_max_unwindowed_list_children, 0)
  assert_eq(plan.inspection_max_unkeyed_list_children, 0)
  assert_eq(plan.inspection_max_duplicate_list_keys, 0)
  assert_eq(plan.inspection_max_backend_events, 0)
  assert_eq(plan.inspection_max_backend_streams, 0)
  assert_eq(plan.inspection_max_backend_reviews, 0)
  assert_eq(plan.inspection_max_backend_cancels, 0)
  assert_eq(plan.inspection_max_backend_retries, 0)
  assert_eq(plan.inspection_max_scene_assets, 0)
  assert_eq(plan.inspection_max_scene_remote_assets, 0)
  assert_eq(plan.inspection_max_scene_package_bytes, 0)
  assert_eq(plan.profile_max_communication_unresolved_reviews, 0)
  assert_eq(plan.profile_max_route_diagnostic_routes, 0)
  assert_eq(plan.profile_max_route_diagnostics, 0)
  assert_eq(plan.profile_max_unwindowed_list_children, 0)
  assert_eq(plan.profile_max_unkeyed_list_children, 0)
  assert_eq(plan.profile_max_duplicate_list_keys, 0)
  assert_eq(plan.profile_max_tool_result_missing_acks, 0)
  assert_eq(plan.profile_max_snapshot_full_replaces, 0)
  assert_eq(plan.profile_max_scene_surface_fallbacks, 0)
  assert_eq(plan.profile_max_scene_insecure_remote_assets, 0)
  assert_eq(plan.profile_max_scene_unapproved_remote_assets, 0)
  assert_eq(plan.profile_max_scene_deferred_assets, 0)
  assert_true(plan.summary.contains("budget=tiny"))
  assert_true(plan.summary.contains("render_budget=tight"))
  assert_true(plan.summary.contains("inspection_max_route_risk=1000"))
  assert_true(plan.summary.contains("inspection_max_update_payload=0"))
  assert_true(plan.summary.contains("inspection_max_update_ops=0"))
  assert_true(
    plan.summary.contains("inspection_max_unwindowed_list_children=0"),
  )
  assert_true(plan.summary.contains("inspection_max_unkeyed_list_children=0"))
  assert_true(plan.summary.contains("inspection_max_duplicate_list_keys=0"))
  assert_true(plan.summary.contains("inspection_max_backend_events=0"))
  assert_true(
    plan.summary.contains("profile_max_communication_unresolved_reviews=0"),
  )
  assert_true(plan.summary.contains("profile_max_route_diagnostic_routes=0"))
  assert_true(plan.summary.contains("profile_max_route_diagnostics=0"))
  assert_true(plan.summary.contains("profile_max_unwindowed_list_children=0"))
  assert_true(plan.summary.contains("profile_max_unkeyed_list_children=0"))
  assert_true(plan.summary.contains("profile_max_duplicate_list_keys=0"))
  assert_true(plan.summary.contains("profile_max_tool_result_missing_acks=0"))
  assert_true(
    plan.summary.contains("profile_max_scene_unapproved_remote_assets=0"),
  )
  assert_true(plan.summary.contains("profile_max_scene_deferred_assets=0"))
  assert_true(plan.summary.contains("profile_max_degraded_scenes=0"))
  assert_true(
    plan.steps[8].command.contains(
      "moon run cmd/main -- inspect --target wechat --example agent_map --strict --budget tiny --render-budget tight",
    ),
  )
  assert_true(
    plan.steps[9].command.contains(
      "moon run cmd/main -- build --target wechat --example agent_map --strict --budget tiny --render-budget tight",
    ),
  )
  assert_true(plan.steps[10].command.contains("watch --target wechat"))
  assert_true(
    plan.steps[10].command.contains(
      "--out _build/bunnia/watch/wechat/agent_map",
    ),
  )
  assert_true(plan.steps[10].command.contains("--once"))
  assert_true(
    plan.steps[11].command.contains(
      "--snapshot-out /tmp/bunnia-ci/wechat/agent_map.snapshot.txt",
    ),
  )
  assert_true(plan.steps[11].command.contains("--render-budget tight"))
  assert_eq(plan.steps[6].command, "sh scripts/validate_boundaries.sh")
  assert_eq(plan.steps[12].command, "sh scripts/scaffold_smoke.sh")
}

///|
test "ci plan accepts generic post build steps" {
  let post_build : Array[@tooling.CiPlanStep] = [
    @tooling.ci_plan_step(
      "ordinary-copy", "sh scripts/validate_example_copy.sh _build/example", "reject ordinary copy leaks",
    ),
  ]
  let plan = @tooling.ci_plan(
    examples=["agent_map"],
    post_build_steps=post_build,
  )
  assert_eq(plan.step_count, 14)
  assert_eq(plan.steps[9].name, "build-agent_map")
  assert_eq(plan.steps[10].name, "ordinary-copy")
  assert_eq(
    plan.steps[10].command,
    "sh scripts/validate_example_copy.sh _build/example",
  )
  assert_eq(plan.steps[11].name, "watch-once-agent_map")
  assert_true(plan.summary.contains("steps=14"))
}

///|
test "ci plan shell script is deterministic and runnable" {
  let plan = @tooling.ci_plan(examples=["agent_map"])
  let script = @tooling.ci_plan_shell_script(plan)
  assert_true(script.has_prefix("#!/usr/bin/env sh\nset -eu\n"))
  assert_true(script.contains("# Generated by Bunnia ci-plan --script."))
  assert_true(script.contains("# Bunnia CI profile gate: budget=tight"))
  assert_true(script.contains("printf '%s\\n' \"==> check\""))
  assert_true(script.contains("# type-check every package\nmoon check\n"))
  assert_true(script.contains("sh scripts/validate_boundaries.sh"))
  assert_true(script.contains("moon run cmd/main -- limits --target wechat"))
  assert_true(
    script.contains(
      "moon run cmd/main -- watch --target wechat --example agent_map --out _build/bunnia/watch/wechat/agent_map --once --strict --budget tight --render-budget tight",
    ),
  )
  assert_true(
    script.contains(
      "moon run cmd/main -- snapshot --target wechat --example agent_map --snapshot-out _build/bunnia/snapshots/wechat/agent_map.snapshot.txt --strict --budget tight --render-budget tight",
    ),
  )
  assert_true(script.contains("printf '%s\\n' \"==> scaffold-smoke\""))
  assert_true(script.contains("sh scripts/scaffold_smoke.sh"))
  assert_true(!script.contains("exit 1"))
}

///|
test "ci plan shell script exits before bad workflow commands" {
  let plan = @tooling.ci_plan(target="alipay", budget_profile="oversized", examples=[
    "agent_map",
  ])
  let script = @tooling.ci_plan_shell_script(plan)
  assert_true(script.contains("Bunnia CI plan diagnostics:"))
  assert_eq(plan.target_known, true)
  assert_eq(plan.target_generator_status_id, "available")
  assert_eq(plan.target_generator_available, true)
  assert_true(script.contains("ci-budget-profile-unknown:oversized"))
  assert_true(script.contains("exit 1\n"))
  assert_true(!script.contains("moon run cmd/main -- build --target alipay"))
}

///|
test "ci plan gives generic targets the full generated-output workflow" {
  let plan = @tooling.ci_plan(target="alipay", examples=["agent_map"])
  assert_eq(plan.target_known, true)
  assert_eq(plan.target_generator_status_id, "available")
  assert_eq(plan.target_generator_available, true)
  assert_eq(plan.diagnostics.length(), 0)
  assert_eq(plan.step_count, 13)
  assert_eq(
    plan.steps[7].command,
    "moon run cmd/main -- limits --target alipay",
  )
  assert_eq(plan.steps[8].name, "inspect-agent_map")
  assert_true(plan.steps[8].command.contains("inspect --target alipay"))
  assert_true(plan.steps[8].purpose.contains("generic mini-app"))
  assert_eq(plan.steps[9].name, "build-agent_map")
  assert_true(plan.steps[9].command.contains("build --target alipay"))
  assert_eq(plan.steps[10].name, "watch-once-agent_map")
  assert_true(plan.steps[10].command.contains("watch --target alipay"))
  assert_true(plan.steps[10].command.contains("--once"))
  assert_eq(plan.steps[11].name, "snapshot-agent_map")
  assert_true(plan.steps[11].command.contains("snapshot --target alipay"))
  assert_true(plan.steps[11].command.contains("alipay/agent_map.snapshot.txt"))
  assert_eq(plan.steps[12].name, "scaffold-smoke")
  assert_true(plan.summary.contains("target_generator_status=available"))
  assert_true(plan.summary.contains("target_generator=true"))
}

///|
test "ci plan shell script includes generic target workflow" {
  let plan = @tooling.ci_plan(target="tiktok", examples=["agent_map"])
  let script = @tooling.ci_plan_shell_script(plan)
  assert_eq(plan.step_count, 13)
  assert_true(script.contains("moon run cmd/main -- inspect --target tiktok"))
  assert_true(script.contains("moon run cmd/main -- build --target tiktok"))
  assert_true(script.contains("moon run cmd/main -- watch --target tiktok"))
  assert_true(script.contains("--out _build/bunnia/watch/tiktok/agent_map"))
  assert_true(script.contains("moon run cmd/main -- snapshot --target tiktok"))
  assert_true(
    script.contains(
      "--snapshot-out _build/bunnia/snapshots/tiktok/agent_map.snapshot.txt",
    ),
  )
  assert_true(script.contains("printf '%s\\n' \"==> scaffold-smoke\""))
  assert_true(!script.contains("exit 1"))
}

///|
test "ci plan diagnoses unknown budget profiles" {
  let plan = @tooling.ci_plan(
    target="alipay",
    budget_profile="oversized",
    render_budget_profile="microscopic",
    examples=["agent_map"],
  )
  assert_eq(plan.diagnostics.length(), 2)
  assert_eq(plan.target_known, true)
  assert_eq(plan.target_generator_status_id, "available")
  assert_eq(plan.target_generator_available, true)
  assert_true(plan.diagnostics.contains("ci-budget-profile-unknown:oversized"))
  assert_true(
    plan.diagnostics.contains("ci-render-budget-profile-unknown:microscopic"),
  )
  assert_true(plan.summary.contains("diagnostics=2"))
  assert_true(plan.summary.contains("target_generator_status=available"))
  assert_true(plan.summary.contains("target_generator=true"))
  assert_eq(plan.inspection_max_route_risk_score, 250000)
  assert_eq(plan.inspection_max_update_payload_bytes, 8192)
  assert_eq(plan.inspection_max_update_operations, 64)
  assert_eq(plan.inspection_max_unwindowed_list_children, 64)
  assert_eq(plan.inspection_max_unkeyed_list_children, 0)
  assert_eq(plan.inspection_max_duplicate_list_keys, 0)
  assert_eq(plan.inspection_max_backend_events, 64)
  assert_eq(plan.profile_max_route_diagnostic_routes, 0)
  assert_eq(plan.profile_max_route_diagnostics, 0)
  assert_eq(plan.profile_max_unwindowed_list_children, 64)
  assert_eq(plan.profile_max_unkeyed_list_children, 0)
  assert_eq(plan.profile_max_duplicate_list_keys, 0)
  assert_eq(plan.profile_max_communication_unresolved_reviews, 16)
  assert_eq(plan.profile_max_tool_result_missing_acks, 0)
  assert_eq(plan.profile_max_snapshot_full_replaces, 1)
  assert_eq(plan.profile_max_scene_surface_fallbacks, 4)
  assert_eq(plan.profile_max_scene_insecure_remote_assets, 0)
  assert_eq(plan.profile_max_scene_unapproved_remote_assets, 0)
  assert_eq(plan.profile_max_scene_deferred_assets, 0)
  assert_true(plan.inspection_gate_summary.contains("budget=oversized"))
  assert_true(plan.inspection_gate_summary.contains("max_update_payload=8192"))
  assert_true(plan.inspection_gate_summary.contains("max_update_ops=64"))
  assert_true(
    plan.inspection_gate_summary.contains("max_unwindowed_list_children=64"),
  )
  assert_true(
    plan.inspection_gate_summary.contains("max_unkeyed_list_children=0"),
  )
  assert_true(
    plan.inspection_gate_summary.contains("max_duplicate_list_keys=0"),
  )
  assert_true(plan.profile_gate_summary.contains("budget=oversized"))
  assert_true(
    plan.profile_gate_summary.contains("max_route_diagnostic_routes=0"),
  )
  assert_true(plan.profile_gate_summary.contains("max_route_diagnostics=0"))
  assert_true(
    plan.profile_gate_summary.contains("max_unwindowed_list_children=64"),
  )
  assert_true(plan.profile_gate_summary.contains("max_unkeyed_list_children=0"))
  assert_true(plan.profile_gate_summary.contains("max_duplicate_list_keys=0"))
  assert_true(
    plan.profile_gate_summary.contains(
      "max_communication_unresolved_reviews=16",
    ),
  )
  assert_true(plan.profile_gate_summary.contains("max_scene_deferred_assets=0"))
}

///|
test "ci plan distinguishes unknown targets from deferred generators" {
  let plan = @tooling.ci_plan(target="unknown-mini", examples=["agent_map"])
  assert_eq(plan.target_known, false)
  assert_eq(plan.target_generator_status_id, "unknown")
  assert_eq(plan.target_generator_available, false)
  assert_true(
    plan.diagnostics.contains("ci-platform-target-unknown:unknown-mini"),
  )
  assert_true(plan.summary.contains("target_generator_status=unknown"))
}
