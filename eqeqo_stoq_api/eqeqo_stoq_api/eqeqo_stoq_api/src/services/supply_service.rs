use crate::models::supply::Supply;

pub async fn get_all_supplies_service() -> Vec<Supply> {
    vec![
        Supply { id: 1, name: "Screws".to_string() },
        Supply { id: 2, name: "Nuts".to_string() },
        Supply { id: 3, name: "Bolts".to_string() },
    ]
}
