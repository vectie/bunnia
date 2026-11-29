///|
test "moontown projection filters discovery and inventory ownership views" {
  let projection = @moontown_miniapp.demo_projection()
  assert_eq(@moontown_miniapp.search_results(projection).length(), 1)
  assert_true(
    @moontown_miniapp.unified_discovery_results(projection).length() >= 6,
  )
  assert_true(
    @moontown_miniapp.filtered_discovery_results(projection).length() >= 6,
  )
  assert_eq(
    @moontown_miniapp.discovery_results_by_kind(projection, "user").length(),
    3,
  )
  assert_eq(
    @moontown_miniapp.discovery_results_by_kind(projection, "circle").length(),
    2,
  )
  assert_eq(
    @moontown_miniapp.discovery_results_by_kind(projection, "product").length(),
    1,
  )
  assert_eq(
    @moontown_miniapp.discovery_results_by_kind(projection, "demand").length(),
    1,
  )
  assert_eq(
    @moontown_miniapp.discovery_results_by_kind(projection, "event").length(),
    1,
  )
  assert_eq(
    @moontown_miniapp.discovery_results_by_kind(projection, "post").length(),
    1,
  )
  assert_eq(@moontown_miniapp.market_discovery_results(projection).length(), 4)
  assert_eq(@moontown_miniapp.visible_watches(projection).length(), 1)
  assert_eq(
    @moontown_miniapp.visible_watches(projection)[0].target_ref,
    "building:policy-hall",
  )
  let people = @moontown_miniapp.switch_discovery_filter(projection, "user")
  assert_eq(@moontown_miniapp.selected_discovery_filter(people).id, "user")
  assert_eq(@moontown_miniapp.filtered_discovery_results(people).length(), 3)
  let circles = @moontown_miniapp.switch_discovery_filter(projection, "circle")
  assert_eq(@moontown_miniapp.selected_discovery_filter(circles).id, "circle")
  assert_eq(@moontown_miniapp.filtered_discovery_results(circles).length(), 2)
  let products = @moontown_miniapp.switch_discovery_filter(
    projection, "product",
  )
  assert_eq(@moontown_miniapp.selected_discovery_filter(products).id, "product")
  assert_eq(@moontown_miniapp.filtered_discovery_results(products).length(), 1)
  let demands = @moontown_miniapp.switch_discovery_filter(projection, "demand")
  assert_eq(@moontown_miniapp.selected_discovery_filter(demands).id, "demand")
  assert_eq(@moontown_miniapp.filtered_discovery_results(demands).length(), 1)
  let events = @moontown_miniapp.switch_discovery_filter(projection, "event")
  assert_eq(@moontown_miniapp.selected_discovery_filter(events).id, "event")
  assert_eq(@moontown_miniapp.filtered_discovery_results(events).length(), 1)
  let posts = @moontown_miniapp.switch_discovery_filter(projection, "post")
  assert_eq(@moontown_miniapp.selected_discovery_filter(posts).id, "post")
  assert_eq(@moontown_miniapp.filtered_discovery_results(posts).length(), 1)
  let buildings_only = @moontown_miniapp.switch_discovery_filter(
    projection, "building",
  )
  assert_eq(
    @moontown_miniapp.selected_discovery_filter(buildings_only).id,
    "building",
  )
  assert_eq(
    @moontown_miniapp.filtered_discovery_results(buildings_only).length(),
    1,
  )
  let placeable = @moontown_miniapp.switch_discovery_filter(
    projection, "placeable",
  )
  assert_eq(
    @moontown_miniapp.selected_discovery_filter(placeable).id,
    "placeable",
  )
  assert_eq(@moontown_miniapp.filtered_discovery_results(placeable).length(), 1)
  assert_eq(
    @moontown_miniapp.filtered_discovery_results(placeable)[0].target_ref,
    "building:published-agent-lab",
  )
  assert_eq(@moontown_miniapp.owned_buildings(projection).length(), 1)
  assert_eq(@moontown_miniapp.owned_books(projection).length(), 1)
  assert_eq(@moontown_miniapp.ownership_stats(projection).length(), 7)
  assert_eq(@moontown_miniapp.ownership_stats(projection)[0].id, "placements")
  assert_eq(@moontown_miniapp.ownership_stats(projection)[0].value, 1)
  assert_eq(@moontown_miniapp.ownership_stats(projection)[6].id, "watches")
  assert_eq(@moontown_miniapp.ownership_stats(projection)[6].value, 1)
  assert_eq(projection.ownership_filters.length(), 7)
  assert_eq(@moontown_miniapp.selected_ownership_filter(projection).id, "all")
  assert_eq(@moontown_miniapp.ownership_items(projection).length(), 5)
  assert_eq(@moontown_miniapp.filtered_ownership_items(projection).length(), 5)
  let owned = @moontown_miniapp.ownership_items(projection)
  assert_eq(owned[0].action_label, "Submit")
  assert_eq(owned[0].action_message, "submit-private-building")
  assert_eq(owned[1].action_message, "select-policy-hall")
  assert_eq(owned[2].action_message, "tab-messages")
  assert_eq(owned[3].action_label, "Chat")
  assert_eq(owned[3].action_message, "tab-messages")
  assert_eq(owned[4].kind, "watch")
  assert_eq(owned[4].action_message, "select-policy-hall")
  let default_alerts = @moontown_miniapp.workbench_alerts(projection)
  assert_eq(default_alerts.length(), 1)
  assert_eq(default_alerts[0].id, "stale-backend")
  let placements = @moontown_miniapp.switch_ownership_filter(
    projection, "placements",
  )
  assert_eq(
    @moontown_miniapp.selected_ownership_filter(placements).kind,
    "placement",
  )
  assert_eq(@moontown_miniapp.filtered_ownership_items(placements).length(), 1)
  assert_eq(
    @moontown_miniapp.filtered_ownership_items(placements)[0].title,
    "Policy Hall",
  )
  let drafts = @moontown_miniapp.switch_ownership_filter(projection, "drafts")
  assert_eq(@moontown_miniapp.selected_ownership_filter(drafts).id, "drafts")
  assert_eq(@moontown_miniapp.filtered_ownership_items(drafts).length(), 3)
  let books = @moontown_miniapp.switch_ownership_filter(projection, "books")
  assert_eq(@moontown_miniapp.selected_ownership_filter(books).kind, "book")
  assert_eq(@moontown_miniapp.filtered_ownership_items(books).length(), 1)
  assert_eq(
    @moontown_miniapp.filtered_ownership_items(books)[0].title,
    "Private Agent Lab Book",
  )
  let agents = @moontown_miniapp.switch_ownership_filter(projection, "agents")
  assert_eq(@moontown_miniapp.selected_ownership_filter(agents).kind, "agent")
  assert_eq(@moontown_miniapp.filtered_ownership_items(agents).length(), 1)
  assert_eq(
    @moontown_miniapp.filtered_ownership_items(agents)[0].title,
    "Builder",
  )
  let watches = @moontown_miniapp.switch_ownership_filter(projection, "watches")
  assert_eq(@moontown_miniapp.selected_ownership_filter(watches).kind, "watch")
  assert_eq(@moontown_miniapp.filtered_ownership_items(watches).length(), 1)
  assert_eq(
    @moontown_miniapp.filtered_ownership_items(watches)[0].title,
    "Policy Hall",
  )
}
