use crate::services::supply_service;
use httpageboy::{Request, Response, StatusCode};

pub async fn get_all_supplies_handler(_request: &Request) -> Response {
    let supplies = supply_service::get_all_supplies_service().await;
    let content = match serde_json::to_string(&supplies) {
        Ok(json) => json.as_bytes().to_vec(),
        Err(_) => {
            return Response {
                status: StatusCode::InternalServerError.to_string(),
                content_type: "text/plain".to_string(),
                content: "Failed to serialize response data.".as_bytes().to_vec(),
            };
        }
    };
    Response {
        status: StatusCode::Ok.to_string(),
        content_type: "application/json".to_string(),
        content,
    }
}
