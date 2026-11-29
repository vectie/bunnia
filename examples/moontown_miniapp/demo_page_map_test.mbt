///|
test "moontown miniapp generated page renders map and shell" {
  let page = @moontown_miniapp.demo_wechat_page()
  assert_true(page.wxml.contains("Moontown"))
  assert_true(page.wxml.contains("moontown-map-fullscreen"))
  assert_true(!page.wxml.contains("movable-area"))
  assert_true(!page.wxml.contains("movable-view"))
  assert_true(page.wxml.contains("moontown-map-touch-area"))
  assert_true(page.wxml.contains("moontown-map-drag-content"))
  assert_true(page.wxml.contains("style=\"{{mapViewport.style}}\""))
  assert_true(page.wxml.contains("bindtouchstart=\"onMoontownMapTouchStart\""))
  assert_true(page.wxml.contains("catchtouchmove=\"onMoontownMapTouchMove\""))
  assert_true(page.wxml.contains("bindtouchend=\"onMoontownMapTouchEnd\""))
  assert_true(!page.wxml.contains("moontown-map-backfill"))
  assert_true(page.wxml.contains("moontown-wenyu-energy-valley-map-image"))
  assert_true(
    page.wxml.contains(
      "data-asset-id=\"moontown-wenyu-energy-valley-20260727\"",
    ),
  )
  assert_true(
    page.wxml.contains(
      "src=\"/assets/moontown_wenyu_energy_valley_20260727.jpg\"",
    ),
  )
  assert_true(
    page.wxml.contains("data-building-family=\"canonical-wenyu-energy-valley\""),
  )
  assert_true(page.wxml.contains("left:1228rpx;top:690rpx"))
  assert_true(page.wxml.contains("moontown-map-marker"))
  assert_true(page.wxml.contains("Town Gate"))
  assert_true(!page.wxml.contains("System Gateway"))
  assert_true(page.wxml.contains("moontown-thread-pin"))
  assert_true(page.wxml.contains("Review"))
  assert_true(page.wxml.contains("Open"))
  assert_true(
    page.wxml.contains(
      "town.selectedBuildingId == 'policy-hall' ? 'selected' : ''",
    ),
  )
  assert_true(page.wxml.contains("bunnia-status-review"))
  assert_eq(string_occurrence_count(page.wxml, "moontown-map-marker-kind"), 0)
  assert_true(page.wxml.contains("moontown-topbar"))
  assert_true(page.wxml.contains("moontown-map-focus-controls"))
  assert_true(
    page.wxml.contains("data-bunnia-message=\"enter-map-fullscreen\""),
  )
  assert_true(page.wxml.contains("data-bunnia-message=\"exit-map-fullscreen\""))
  assert_true(page.wxml.contains("<text>Full map</text>"))
  assert_true(page.wxml.contains("<text>Done</text>"))
  assert_true(!page.wxml.contains("moontown-left-hud"))
  assert_true(page.wxml.contains("moontown-right-hud"))
  assert_true(!page.wxml.contains("moontown-bottom-hud"))
  assert_true(page.wxml.contains("moontown-place-facts"))
  assert_true(page.wxml.contains("moontown-tabbar"))
  assert_true(page.wxml.contains("data-map-surface=\"true\""))
  assert_true(!page.wxml.contains("First Visit"))
  assert_true(!page.wxml.contains("moontown-guide-step"))
  assert_true(!page.wxml.contains("Identity Setup"))
  assert_true(!page.wxml.contains("Town Builder"))
  assert_true(!page.wxml.contains("Accept Consent"))
  assert_true(!page.wxml.contains("Realm is the map"))
  assert_true(!page.wxml.contains("Product Market"))
  assert_true(page.wxml.contains("Discover"))
  assert_true(page.wxml.contains("Messages"))
  assert_true(!page.wxml.contains("My Town"))
}
