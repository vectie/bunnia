///|
test "moontown projection handles reviews setup readiness and lifecycle actions" {
  let projection = @moontown_miniapp.demo_projection()
  let accepted = @moontown_miniapp.accept_review(
    projection, "review-policy-memory",
  )
  assert_eq(@moontown_miniapp.pending_reviews(accepted).length(), 0)
  assert_eq(@moontown_miniapp.review_runs(accepted).length(), 0)
  assert_eq(
    @moontown_miniapp.selected_building_book(accepted).accepted_memory_count,
    13,
  )
  assert_eq(
    @moontown_miniapp.selected_building_book(accepted).pending_review_count,
    0,
  )
  let rejected = @moontown_miniapp.reject_review(
    projection, "review-policy-memory",
  )
  assert_eq(@moontown_miniapp.pending_reviews(rejected).length(), 0)
  assert_eq(@moontown_miniapp.review_runs(rejected).length(), 0)
  assert_eq(@moontown_miniapp.active_runs(rejected).length(), 3)
  assert_eq(
    @moontown_miniapp.selected_building_runs(rejected)[0].status,
    "rejected",
  )
  let rejected_run_actions = @moontown_miniapp.run_actions(
    @moontown_miniapp.selected_building_runs(rejected)[0],
  )
  assert_true(!rejected_run_actions[1].allowed)
  assert_true(!rejected_run_actions[2].allowed)
  assert_true(!rejected_run_actions[3].allowed)
  assert_true(rejected_run_actions[4].allowed)
  let rejected_alerts = @moontown_miniapp.workbench_alerts(rejected)
  assert_true(rejected_alerts.length() >= 2)
  assert_eq(rejected_alerts[0].id, "retry-runs")
  assert_eq(rejected_alerts[0].status, "failed")
  let tabbed = @moontown_miniapp.switch_tab(projection, "discover")
  assert_eq(tabbed.active_tab_id, "discover")
  let onboarded = @moontown_miniapp.complete_onboarding(projection)
  assert_true(onboarded.onboarding_completed)
  let profiled = @moontown_miniapp.complete_profile_setup(
    @moontown_miniapp.accept_profile_consent(
      @moontown_miniapp.select_role(projection, "explorer"),
    ),
  )
  assert_eq(profiled.profile.role_id, "explorer")
  assert_true(profiled.profile.consent_accepted)
  assert_true(@moontown_miniapp.profile_ready_to_publish(profiled))
  let ready_alerts = @moontown_miniapp.workbench_alerts(profiled)
  assert_eq(ready_alerts.length(), 1)
  assert_eq(ready_alerts[0].id, "stale-backend")
  let ready_gates = @moontown_miniapp.setup_gates(profiled)
  assert_true(ready_gates[2].complete)
  assert_true(ready_gates[3].complete)
  assert_true(ready_gates[4].complete)
  assert_true(ready_gates[5].complete)
  let default_actions = @moontown_miniapp.selected_building_lifecycle_actions(
    projection,
  )
  assert_eq(default_actions.length(), 8)
  assert_eq(default_actions[0].id, "ask")
  assert_true(default_actions[0].allowed)
  assert_eq(default_actions[0].book_id, "book-policy-hall")
  assert_eq(default_actions[1].id, "edit")
  assert_true(!default_actions[1].allowed)
  assert_eq(default_actions[1].reason, "owner only")
  assert_eq(default_actions[2].id, "place")
  assert_true(!default_actions[2].allowed)
  assert_eq(default_actions[2].reason, "already placed")
  assert_eq(default_actions[4].id, "submit")
  assert_true(!default_actions[4].allowed)
  assert_eq(default_actions[4].reason, "owner only")
  assert_eq(default_actions[5].id, "publish")
  assert_true(!default_actions[5].allowed)
  let default_steps = @moontown_miniapp.publication_steps(projection)
  assert_eq(default_steps.length(), 6)
  assert_eq(default_steps[0].id, "draft")
  assert_true(default_steps[0].current)
  assert_true(!default_steps[1].blocked)
  assert_eq(default_steps[2].id, "review")
  assert_eq(default_steps[3].id, "approve")
  let ready_created = @moontown_miniapp.create_private_building(
    profiled, "ready-agent-lab", "Ready Agent Lab",
  )
  let ready_actions = @moontown_miniapp.selected_building_lifecycle_actions(
    ready_created,
  )
  assert_eq(ready_actions[1].id, "edit")
  assert_true(ready_actions[1].allowed)
  assert_eq(ready_actions[1].reason, "draft editable")
  assert_true(ready_actions[3].allowed)
  assert_eq(ready_actions[3].reason, "private draft")
  assert_true(ready_actions[4].allowed)
  assert_eq(ready_actions[4].reason, "ready for review")
  assert_true(!ready_actions[5].allowed)
  assert_eq(ready_actions[5].reason, "ready for review")
  assert_true(ready_actions[6].allowed)
  let ready_steps = @moontown_miniapp.publication_steps(ready_created)
  assert_true(ready_steps[0].current)
  assert_eq(ready_steps[1].status, "draft")
}
