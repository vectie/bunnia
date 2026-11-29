///|
test "moontown projection exposes attention messages agents and town pulse work" {
  let projection = @moontown_miniapp.demo_projection()
  assert_eq(@moontown_miniapp.unread_notifications(projection).length(), 5)
  assert_eq(
    @moontown_miniapp.subscription_notifications(projection).length(),
    1,
  )
  assert_eq(@moontown_miniapp.visible_notifications(projection).length(), 7)
  assert_eq(@moontown_miniapp.filtered_notifications(projection).length(), 7)
  let task_notices = @moontown_miniapp.switch_notification_channel(
    projection, "tasks",
  )
  assert_eq(
    @moontown_miniapp.selected_notification_channel(task_notices).id,
    "tasks",
  )
  assert_eq(@moontown_miniapp.filtered_notifications(task_notices).length(), 1)
  assert_eq(
    @moontown_miniapp.filtered_notifications(task_notices)[0].kind,
    "agent-run",
  )
  let review_notices = @moontown_miniapp.switch_notification_channel(
    projection, "reviews",
  )
  assert_eq(
    @moontown_miniapp.selected_notification_channel(review_notices).id,
    "reviews",
  )
  assert_eq(
    @moontown_miniapp.filtered_notifications(review_notices).length(),
    1,
  )
  assert_eq(
    @moontown_miniapp.filtered_notifications(review_notices)[0].kind,
    "review",
  )
  assert_eq(@moontown_miniapp.visible_runs(projection).length(), 4)
  assert_eq(@moontown_miniapp.visible_messages(projection).length(), 3)
  assert_eq(
    @moontown_miniapp.selected_building_messages(projection).length(),
    2,
  )
  assert_eq(@moontown_miniapp.visible_tool_results(projection).length(), 2)
  assert_eq(@moontown_miniapp.tool_result_cards(projection).length(), 2)
  assert_eq(
    @moontown_miniapp.tool_result_cards(projection)[0].id,
    "tool-policy-summary",
  )
  let bob_projection = @moontown_miniapp.switch_mock_user(projection, "user-b")
  assert_eq(@moontown_miniapp.visible_messages(bob_projection).length(), 2)
  assert_eq(@moontown_miniapp.visible_reviews(projection).length(), 1)
  assert_eq(@moontown_miniapp.active_runs(projection).length(), 3)
  assert_eq(@moontown_miniapp.review_runs(projection).length(), 1)
  assert_eq(@moontown_miniapp.pending_reviews(projection).length(), 1)
  assert_eq(@moontown_miniapp.selected_building_runs(projection).length(), 1)
  assert_eq(@moontown_miniapp.selected_building_agents(projection).length(), 1)
  assert_eq(
    @moontown_miniapp.selected_building_agents(projection)[0].id,
    "agent-policy-guide",
  )
  let empty_worker_projection = @moontown_miniapp.place_published_building(
    projection, "published-agent-lab",
  )
  assert_eq(
    @moontown_miniapp.selected_building(empty_worker_projection).id,
    "published-agent-lab",
  )
  assert_eq(
    @moontown_miniapp.selected_building_agents(empty_worker_projection).length(),
    0,
  )
  let policy_run_actions = @moontown_miniapp.run_actions(
    @moontown_miniapp.selected_building_runs(projection)[0],
  )
  assert_eq(policy_run_actions.length(), 5)
  assert_eq(policy_run_actions[0].id, "open-building")
  assert_true(policy_run_actions[0].allowed)
  assert_eq(policy_run_actions[1].id, "review-accept")
  assert_true(policy_run_actions[1].allowed)
  assert_eq(policy_run_actions[2].id, "review-reject")
  assert_true(policy_run_actions[2].allowed)
  assert_eq(policy_run_actions[3].id, "cancel")
  assert_true(!policy_run_actions[3].allowed)
  assert_eq(policy_run_actions[4].id, "retry")
  assert_eq(policy_run_actions[4].message, "retry-run")
  assert_true(!policy_run_actions[4].allowed)
  let running_run_actions = @moontown_miniapp.run_actions(
    @moontown_miniapp.active_runs(projection)[1],
  )
  assert_eq(running_run_actions[3].id, "cancel")
  assert_true(running_run_actions[3].allowed)
  assert_eq(running_run_actions[3].message, "cancel-run")
  assert_eq(@moontown_miniapp.visible_audit_events(projection).length(), 4)
  assert_eq(
    @moontown_miniapp.selected_building_audit_events(projection).length(),
    1,
  )
  assert_eq(@moontown_miniapp.owned_audit_events(projection).length(), 2)
  assert_eq(@moontown_miniapp.town_activity_items(projection).length(), 5)
  assert_eq(@moontown_miniapp.home_town_stats(projection).length(), 5)
  assert_eq(@moontown_miniapp.community_presence(projection).length(), 4)
  assert_eq(projection.districts[4].feature_kind, "credential")
  assert_eq(projection.districts[4].action_label, "Verify")
  assert_eq(projection.districts[0].action_message, "tab-discover")
  assert_eq(projection.districts[1].action_message, "tab-messages")
  assert_eq(projection.districts[4].action_message, "tab-my")
  assert_eq(projection.buildings.length(), 10)
  assert_eq(projection.placements.length(), 1)
  assert_eq(@moontown_miniapp.visible_placements(projection).length(), 1)
  assert_eq(@moontown_miniapp.placed_buildings(projection).length(), 1)
  assert_eq(@moontown_miniapp.placed_buildings(projection)[0].id, "policy-hall")
  assert_true(
    @moontown_miniapp.placement_for_building(projection, "policy-hall")
    is Some(_),
  )
  assert_true(
    @moontown_miniapp.placement_for_building(projection, "published-agent-lab")
    is None,
  )
  assert_eq(@moontown_miniapp.visible_buildings(projection).length(), 9)
  assert_eq(@moontown_miniapp.visible_books(projection).length(), 8)
  assert_eq(
    @moontown_miniapp.selected_building_book(projection).id,
    "book-policy-hall",
  )
  let policy_shelf = @moontown_miniapp.selected_building_book_shelf(projection)
  assert_eq(policy_shelf.length(), 2)
  assert_eq(policy_shelf[0].role, "primary")
  assert_eq(policy_shelf[0].book_id, "book-policy-hall")
  assert_eq(policy_shelf[1].role, "support")
  assert_eq(policy_shelf[1].book_id, "book-policy-hall-sources")
  assert_true(policy_shelf[1].safe_summary.contains("Public support sources"))
}
