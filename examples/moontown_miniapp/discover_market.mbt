///|
// Market Board assembly stays compact; lists, entries, and actions live beside it.

///|
fn discover_panel(projection : MiniTownProjection) -> @bunnia.Node {
  @bunnia.view_with_attrs(
    [@bunnia.class_name("mt-panel moontown-discover-board")],
    [
      marketplace_discover_toolbar(),
      marketplace_autocomplete(),
      marketplace_discover_filters(),
      marketplace_request_states(),
      orderlist_panel(),
      marketplace_shared_with_me(),
      marketplace_recommendations(projection),
      marketplace_organic_results(projection),
      marketplace_sponsored_results(projection),
      marketplace_listing_details(),
      marketplace_publisher_preview(projection),
    ],
  )
}
