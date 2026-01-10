const http = require("http");

const hostname = "0.0.0.0";
const port = 3000;

const server = http.createServer((req,res) => {
  if (req.url === "health") {
    res.statusCode = 200;
    res.setHeader("Content-Type", "application/json");
    res.end(JSON,stringify({ status: "ok", service: "api2"}));
    return;
}
    res.statusCode = 200;
    res.setHeader("Content-Type", "text/plain");
    res.end("Hola mundo! Saludos desde Api2");
});
    
 server.listen(port, hostname, () => {
    console.log('api2 escuchando en http://${hostname}:${port}/'); 
 });
 