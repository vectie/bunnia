///|
fn fixture_scene(marker_count : Int32) -> @scene.Scene {
  let markers : Array[@scene.SceneMarker] = []
  for i in 0..<marker_count {
    markers.push(
      @scene.marker(
        id="marker-\{i}",
        label="Marker \{i}",
        x=32 + i * 8,
        y=48 + i * 6,
        status="running",
        tap_message="select-marker-\{i}",
        asset_ref="pin",
      ),
    )
  }
  @scene.scene(
    "fixture-map",
    @scene.scene_size(640, 420),
    [@scene.layer("markers", 1, markers)],
    assets=[@scene.sprite_asset("pin", "/assets/pin.png", 2048)],
  )
}

///|
fn attr_value(attrs : Array[@core.Attr], name : String) -> String {
  for item in attrs {
    if item.name == name {
      return item.value
    }
  }
  ""
}

///|
test "scene render plan keeps small maps full quality" {
  let plan = @scene.plan_scene_render(fixture_scene(12))
  assert_true(plan.mode is StaticMarkup)
  assert_true(plan.quality is FullQuality)
  assert_eq(plan.marker_count, 12)
  assert_eq(plan.layer_count, 1)
  assert_eq(plan.asset_count, 1)
  assert_eq(plan.diagnostics.length(), 0)
}

///|
test "scene render plan degrades large marker sets" {
  let plan = @scene.plan_scene_render_with_budget(
    fixture_scene(12),
    @scene.scene_render_budget(max_layers=4, max_markers=4, max_static_assets=4),
  )
  assert_true(plan.mode is LightweightMarkup)
  assert_true(plan.quality is LightweightQuality)
  assert_eq(plan.marker_count, 12)
  assert_eq(plan.diagnostics.length(), 1)
  assert_true(plan.diagnostics[0].contains("scene-marker-count-over-budget"))
}

///|
test "scene surface plan uses canvas when preferred and supported" {
  let plan = @scene.plan_scene_surface_for_platform(
    fixture_scene(12),
    @core.Wechat,
    preference=PreferCanvasSurface,
  )
  assert_true(plan.requested_mode is CanvasSurface)
  assert_true(plan.mode is CanvasSurface)
  assert_eq(plan.fallback, false)
  assert_eq(plan.diagnostics.length(), 0)
  assert_true(plan.summary.contains("preference=canvas"))
}

///|
test "scene surface plan falls back when canvas is unsupported" {
  let no_canvas = @core.platform_adapter(
    platform=@core.Wechat,
    id="wechat-lite",
    page_component="page",
    tap_event="bindtap",
    supports_canvas=false,
  )
  let plan = @scene.plan_scene_surface(
    fixture_scene(12),
    no_canvas,
    preference=PreferCanvasSurface,
  )
  assert_true(plan.requested_mode is CanvasSurface)
  assert_true(plan.mode is StaticMarkup)
  assert_eq(plan.fallback, true)
  assert_true(plan.diagnostics.contains("scene-canvas-unsupported:wechat-lite"))
}

///|
test "scene surface plan keeps marker-budget fallback explicit" {
  let plan = @scene.plan_scene_surface_for_platform(
    fixture_scene(12),
    @core.Wechat,
    preference=PreferCanvasSurface,
    budget=@scene.scene_render_budget(
      max_layers=4,
      max_markers=4,
      max_static_assets=4,
    ),
  )
  assert_true(plan.requested_mode is CanvasSurface)
  assert_true(plan.mode is LightweightMarkup)
  assert_eq(plan.fallback, true)
  assert_true(
    plan.diagnostics.contains("render:scene-marker-count-over-budget:12/4"),
  )
}

///|
test "budgeted scene view caps visible markers and preserves stable events" {
  let root = @scene.static_scene_view_with_budget(
    fixture_scene(12),
    @scene.scene_render_budget(max_layers=4, max_markers=4, max_static_assets=4),
  )
  let render = @core.plan(root, @core.Wechat)
  assert_eq(attr_value(root.attrs, "data-scene-mode"), "lightweight-markup")
  assert_eq(attr_value(root.attrs, "data-scene-quality"), "lightweight")
  assert_eq(attr_value(root.attrs, "data-markers-total"), "12")
  assert_eq(attr_value(root.attrs, "data-markers-visible"), "4")
  assert_eq(attr_value(root.attrs, "data-scene-degraded"), "true")
  assert_eq(render.scene_count, 1)
  assert_eq(render.scene_marker_count, 12)
  assert_eq(render.scene_visible_marker_count, 4)
  assert_eq(render.scene_asset_count, 1)
  assert_eq(render.degraded_scene_count, 1)
  assert_true(
    render.diagnostics.contains("scene-degraded-count-over-budget:1/0"),
  )
  assert_eq(render.event_messages.length(), 4)
  assert_true(render.event_messages.contains("select-marker-0"))
  assert_true(render.summary.contains("scene_markers=4/12"))
}

///|
test "viewport scene view renders only spatially visible markers" {
  let viewport = @scene.scene_viewport(x=32, y=48, width=32, height=40)
  let root = @scene.static_scene_view_with_viewport(fixture_scene(12), viewport)
  let plan = @scene.plan_scene_render_viewport(
    fixture_scene(12),
    viewport,
    @scene.default_scene_render_budget(),
  )
  let render = @core.plan(root, @core.Wechat)
  assert_eq(plan.marker_count, 12)
  assert_eq(plan.visible_marker_count, 4)
  assert_eq(attr_value(root.attrs, "data-viewport-x"), "32")
  assert_eq(attr_value(root.attrs, "data-viewport-width"), "32")
  assert_eq(attr_value(root.attrs, "data-scene-width"), "640")
  assert_eq(attr_value(root.attrs, "data-render-width"), "32")
  assert_true(attr_value(root.attrs, "style").contains("width: 32rpx"))
  assert_eq(attr_value(root.attrs, "data-markers-total"), "12")
  assert_eq(attr_value(root.attrs, "data-markers-visible"), "4")
  let first_marker = root.children[0].children[0]
  assert_eq(attr_value(first_marker.attrs, "data-x"), "0")
  assert_eq(attr_value(first_marker.attrs, "data-y"), "0")
  assert_true(
    attr_value(first_marker.attrs, "style").contains("left: 0rpx; top: 0rpx"),
  )
  assert_eq(render.scene_count, 1)
  assert_eq(render.scene_marker_count, 12)
  assert_eq(render.scene_visible_marker_count, 4)
  assert_eq(render.scene_asset_count, 1)
  assert_eq(render.degraded_scene_count, 0)
  assert_eq(
    render.diagnostics.contains("scene-degraded-count-over-budget:1/0"),
    false,
  )
  assert_eq(render.event_messages.length(), 4)
  assert_true(render.event_messages.contains("select-marker-0"))
  assert_true(!render.event_messages.contains("select-marker-8"))
}

///|
test "scene markers expose stable hit target dimensions" {
  let root = @scene.static_scene_view(
    @scene.scene("hit-map", @scene.scene_size(320, 240), [
      @scene.layer("markers", 1, [
        @scene.marker(
          id="tap-a",
          label="Tap A",
          x=24,
          y=32,
          tap_message="select-a",
          hit_width=64,
          hit_height=56,
        ),
      ]),
    ]),
  )
  let marker_node = root.children[0].children[0]
  assert_eq(attr_value(marker_node.attrs, "data-hit-width"), "64")
  assert_eq(attr_value(marker_node.attrs, "data-hit-height"), "56")
  assert_true(
    attr_value(marker_node.attrs, "style").contains("min-width: 64rpx"),
  )
  assert_true(
    attr_value(marker_node.attrs, "style").contains("min-height: 56rpx"),
  )
}

///|
test "scene visual quality plan keeps complete maps clean" {
  let input = fixture_scene(4)
  let plan = @scene.plan_scene_visual_quality(input)
  assert_eq(plan.marker_count, 4)
  assert_eq(plan.markers_without_status_count, 0)
  assert_eq(plan.markers_without_tap_count, 0)
  assert_eq(plan.markers_without_asset_ref_count, 0)
  assert_eq(plan.unresolved_asset_ref_count, 0)
  assert_eq(plan.small_hit_target_count, 0)
  assert_eq(plan.diagnostics.length(), 0)
  assert_eq(plan.degraded, false)
  assert_true(plan.summary.contains("missing_status=0"))
}

///|
test "scene visual quality plan reports weak map surfaces" {
  let input = @scene.scene("weak-map", @scene.scene_size(120, 80), [
    @scene.layer("markers", 1, [
      @scene.marker(id="a", label="A", x=10, y=20),
      @scene.marker(
        id="b",
        label="B",
        x=40,
        y=30,
        status="review",
        tap_message="select-b",
        asset_ref="missing",
      ),
    ]),
  ])
  let plan = @scene.plan_scene_visual_quality_with_budget(
    input,
    @scene.scene_render_budget(max_layers=1, max_markers=1, max_static_assets=0),
    @scene.scene_asset_budget(
      max_assets=0,
      max_package_bytes=1,
      max_remote_assets=0,
    ),
    @scene.default_scene_visual_quality_budget(),
  )
  assert_eq(plan.markers_without_status_count, 1)
  assert_eq(plan.markers_without_tap_count, 1)
  assert_eq(plan.markers_without_asset_ref_count, 1)
  assert_eq(plan.unresolved_asset_ref_count, 1)
  assert_eq(plan.small_hit_target_count, 0)
  assert_eq(plan.degraded, true)
  assert_true(plan.diagnostics.contains("scene-width-under-min:120/320"))
  assert_true(plan.diagnostics.contains("scene-height-under-min:80/240"))
  assert_true(plan.diagnostics.contains("scene-markers-without-status:1/0"))
  assert_true(plan.diagnostics.contains("scene-markers-without-tap:1/0"))
  assert_true(plan.diagnostics.contains("scene-markers-without-asset-ref:1/0"))
  assert_true(plan.diagnostics.contains("scene-unresolved-asset-refs:1/0"))
  assert_true(
    plan.diagnostics.contains("render:scene-marker-count-over-budget:2/1"),
  )
}

///|
test "viewport scene visual quality ignores offscreen weak objects" {
  let input = @scene.scene(
    "viewport-quality-map",
    @scene.scene_size(1200, 640),
    [
      @scene.layer(
        "markers",
        1,
        [
          @scene.marker(
            id="visible",
            label="Visible",
            x=96,
            y=96,
            status="ready",
            tap_message="select-visible",
            asset_ref="pin",
          ),
          @scene.marker(id="offscreen", label="Offscreen", x=900, y=500),
        ],
        regions=[
          @scene.region(
            id="offscreen-region",
            label="Offscreen Region",
            x=860,
            y=420,
            width=120,
            height=80,
          ),
        ],
      ),
    ],
    assets=[@scene.sprite_asset("pin", "/assets/pin.png", 2048)],
  )
  let plan = @scene.plan_scene_visual_quality_viewport(
    input,
    @scene.scene_viewport(x=0, y=0, width=320, height=240),
    @scene.default_scene_render_budget(),
    @scene.default_scene_asset_budget(),
    @scene.default_scene_visual_quality_budget(),
  )
  assert_eq(plan.render_plan.marker_count, 2)
  assert_eq(plan.render_plan.visible_marker_count, 1)
  assert_eq(plan.marker_count, 1)
  assert_eq(plan.region_count, 0)
  assert_eq(plan.markers_without_status_count, 0)
  assert_eq(plan.markers_without_tap_count, 0)
  assert_eq(plan.markers_without_asset_ref_count, 0)
  assert_eq(plan.regions_without_status_count, 0)
  assert_eq(plan.regions_without_tap_count, 0)
  assert_eq(plan.degraded, false)
  assert_eq(plan.diagnostics.length(), 0)
  assert_true(plan.summary.contains("markers=1"))
}

///|
test "scene visual quality plan reports small tappable hit targets" {
  let input = @scene.scene(
    "touch-map",
    @scene.scene_size(320, 240),
    [
      @scene.layer("markers", 1, [
        @scene.marker(
          id="small",
          label="Small",
          x=24,
          y=32,
          status="review",
          tap_message="select-small",
          asset_ref="pin",
          hit_width=32,
          hit_height=40,
        ),
      ]),
    ],
    assets=[@scene.sprite_asset("pin", "/assets/pin.png", 2048)],
  )
  let plan = @scene.plan_scene_visual_quality(input)
  assert_eq(plan.small_hit_target_count, 1)
  assert_true(plan.diagnostics.contains("scene-small-hit-targets:1/0"))
  assert_true(plan.summary.contains("small_hit_targets=1"))
}
