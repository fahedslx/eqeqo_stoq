pub mod handlers;
pub mod models;
pub mod router;
pub mod services;

use httpageboy::Server;

#[tokio::main]
async fn main() {
    let serving_url = "127.0.0.1:8080";
    println!("🚀 Escuchando en http://{}", serving_url);

    // TODO: Initialize the database connection pool here.

    let mut server = Server::new(serving_url, None).await.unwrap();

    router::register_routes(&mut server);

    server.run().await;
}
