///|
fn orderlist_input(name : String, hint : String) -> @bunnia.Node {
  @bunnia.node(
    kind="input",
    attrs=[
      @bunnia.attr("name", name),
      @bunnia.attr("placeholder", hint),
      @bunnia.attr("aria-label", hint),
    ],
    children=[],
  )
}

///|
fn orderlist_panel() -> @bunnia.Node {
  @bunnia.view_with_attrs([@bunnia.class_name("mt-panel moontown-orderlist")], [
    @bunnia.view_with_attrs(
      [@bunnia.class_name("moontown-request-board-head")],
      [
        @bunnia.view_with_attrs(
          [@bunnia.class_name("moontown-request-board-title")],
          [
            town_icon("inbox"),
            @bunnia.view_with_attrs(
              [@bunnia.class_name("moontown-market-state-copy")],
              [
                @bunnia.view_with_attrs([@bunnia.class_name("mt-title")], [
                  @bunnia.text("Orderlist"),
                ]),
                @bunnia.view_with_attrs([@bunnia.class_name("mt-meta")], [
                  @bunnia.text(
                    "Post a request, fulfill one for someone else, and review the result.",
                  ),
                ]),
              ],
            ),
          ],
        ),
        @bunnia.form("load-orders", [
          marketplace_submit_button("Refresh orders", "refresh"),
        ]),
      ],
    ),
    @bunnia.form("publish-order", [
      @bunnia.view_with_attrs([@bunnia.class_name("moontown-orderlist-form")], [
        orderlist_input("title", "What do you need?"),
        orderlist_input("description", "Describe the request"),
        orderlist_input("deliverable", "Expected deliverable"),
        orderlist_input("acceptanceCriteria", "How will you accept it?"),
        orderlist_input("tags", "Tags, separated by commas"),
        marketplace_submit_button("Publish order", "check", emphasis="primary"),
      ]),
    ]),
    @bunnia.view_with_attrs(
      [
        @bunnia.class_name("moontown-market-state empty"),
        @bunnia.attr(
          "wx:if", "{{orderlist.remote && orderlist.items.length == 0}}",
        ),
      ],
      [@bunnia.text("No open orders yet. Publish one above or refresh later.")],
    ),
    @bunnia.view_with_attrs(
      [
        @bunnia.class_name("moontown-marketplace-request-list"),
        @bunnia.attr("wx:for", "{{orderlist.items}}"),
        @bunnia.attr("wx:for-item", "item"),
        @bunnia.attr("wx:key", "id"),
      ],
      [orderlist_row()],
    ),
    backend_feedback(
      "orderlist", "Updating orders…", "Orderlist updated. Refresh on the other account to see the change.",
      "Orderlist request failed. Check your session and retry.",
    ),
  ])
}

///|
fn orderlist_row() -> @bunnia.Node {
  @bunnia.view_with_attrs(
    [@bunnia.class_name("moontown-marketplace-request moontown-orderlist-row")],
    [
      @bunnia.view_with_attrs(
        [@bunnia.class_name("moontown-child-task-head")],
        [
          @bunnia.view_with_attrs([@bunnia.class_name("mt-title")], [
            @bunnia.text("{{item.title}}"),
          ]),
          @bunnia.view_with_attrs(
            [@bunnia.class_name("moontown-receipt-stamp {{item.state}}")],
            [@bunnia.text("{{item.state}}")],
          ),
        ],
      ),
      @bunnia.view_with_attrs([@bunnia.class_name("mt-meta")], [
        @bunnia.text("Requested by {{item.requesterId}} · {{item.tags}}"),
      ]),
      @bunnia.view_with_attrs(
        [@bunnia.class_name("moontown-request-message")],
        [@bunnia.text("{{item.description}}")],
      ),
      @bunnia.view_with_attrs([@bunnia.class_name("mt-meta")], [
        @bunnia.text("Deliverable: {{item.deliverable}}"),
      ]),
      @bunnia.view_with_attrs([@bunnia.class_name("mt-meta")], [
        @bunnia.text("Accept when: {{item.acceptanceCriteria}}"),
      ]),
      @bunnia.view_with_attrs(
        [@bunnia.attr("wx:if", "{{item.fulfillmentSummary}}")],
        [
          @bunnia.view_with_attrs(
            [@bunnia.class_name("moontown-request-message")],
            [@bunnia.text("Fulfillment: {{item.fulfillmentSummary}}")],
          ),
          @bunnia.view_with_attrs([@bunnia.class_name("mt-meta")], [
            @bunnia.text(
              "{{item.fulfillmentDecision}} {{item.decisionSummary}}",
            ),
          ]),
        ],
      ),
      orderlist_fulfill_form(),
      orderlist_decision_form("accept", "Accept fulfillment"),
      orderlist_decision_form("reject", "Reject fulfillment"),
      orderlist_cancel_form(),
    ],
  )
}

///|
fn orderlist_fulfill_form() -> @bunnia.Node {
  @bunnia.node(
    kind="form",
    attrs=[
      @bunnia.attr("wx:if", "{{item.canFulfill}}"),
      @bunnia.data("order-id", "{{item.id}}"),
      @bunnia.data("expected-version", "{{item.version}}"),
      @bunnia.class_name("moontown-orderlist-form"),
    ],
    events=[@bunnia.event("submit", "fulfill-order")],
    children=[
      marketplace_hidden_input("orderId", "{{item.id}}"),
      marketplace_hidden_input("expectedVersion", "{{item.version}}"),
      orderlist_input("summary", "Describe what you delivered"),
      orderlist_input("evidenceRefs", "Evidence IDs, separated by commas"),
      marketplace_submit_button(
        "Submit fulfillment",
        "check",
        emphasis="primary",
      ),
    ],
  )
}

///|
fn orderlist_decision_form(decision : String, label : String) -> @bunnia.Node {
  @bunnia.node(
    kind="form",
    attrs=[
      @bunnia.attr("wx:if", "{{item.canDecide}}"),
      @bunnia.data("order-id", "{{item.id}}"),
      @bunnia.data("expected-version", "{{item.version}}"),
      @bunnia.data("decision", decision),
      @bunnia.class_name("moontown-orderlist-form"),
    ],
    events=[@bunnia.event("submit", "decide-order")],
    children=[
      marketplace_hidden_input("orderId", "{{item.id}}"),
      marketplace_hidden_input("expectedVersion", "{{item.version}}"),
      marketplace_hidden_input("decision", decision),
      orderlist_input("decisionSummary", "Review reason"),
      marketplace_submit_button(
        label,
        if decision == "accept" {
          "check"
        } else {
          "close"
        },
      ),
    ],
  )
}

///|
fn orderlist_cancel_form() -> @bunnia.Node {
  @bunnia.node(
    kind="form",
    attrs=[
      @bunnia.attr("wx:if", "{{item.canCancel}}"),
      @bunnia.data("order-id", "{{item.id}}"),
      @bunnia.data("expected-version", "{{item.version}}"),
    ],
    events=[@bunnia.event("submit", "cancel-order")],
    children=[
      marketplace_hidden_input("orderId", "{{item.id}}"),
      marketplace_hidden_input("expectedVersion", "{{item.version}}"),
      marketplace_submit_button("Cancel order", "close"),
    ],
  )
}
