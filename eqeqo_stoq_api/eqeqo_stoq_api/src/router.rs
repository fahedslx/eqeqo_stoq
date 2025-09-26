use crate::handlers::supply_handler;
use httpageboy::{handler, Request, Response, Rt, Server, StatusCode};

pub fn register_routes(server: &mut Server) {
    server.add_route("/ping", Rt::GET, handler!(ping_handler));
    server.add_route(
        "/api/supplies",
        Rt::GET,
        handler!(supply_handler::get_all_supplies_handler),
    );
}

async fn ping_handler(_request: &Request) -> Response {
    Response {
        status: StatusCode::Ok.to_string(),
        content_type: "text/plain".to_string(),
        content: "pong".as_bytes().to_vec(),
    }
}
