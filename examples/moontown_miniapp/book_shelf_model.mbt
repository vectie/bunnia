///|
#derive(Debug, Eq)
pub struct MiniTownBookShelfItem {
  id : String
  book_id : String
  building_id : String
  role : String
  title : String
  safe_summary : String
  visibility : String
  status : String
  accepted_memory_count : Int32
  pending_review_count : Int32
  target_ref : String
}

///|
pub fn mini_town_book_shelf_item(
  id~ : String,
  book_id~ : String,
  building_id~ : String,
  role~ : String,
  title~ : String,
  safe_summary~ : String,
  visibility~ : String,
  status~ : String,
  accepted_memory_count~ : Int32,
  pending_review_count~ : Int32,
  target_ref~ : String,
) -> MiniTownBookShelfItem {
  {
    id,
    book_id,
    building_id,
    role,
    title,
    safe_summary,
    visibility,
    status,
    accepted_memory_count,
    pending_review_count,
    target_ref,
  }
}
