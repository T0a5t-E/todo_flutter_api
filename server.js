const express = require("express");
const bodyParser = require("body-parser");
const cors = require("cors");
const swaggerUi = require("swagger-ui-express");
const swaggerDocument = require("./swagger.json");

const todosRoutes = require("./routes/todos");

const app = express();
app.use(cors());
app.use(bodyParser.json());

// Rutas API
app.use("/todos", todosRoutes);

// Swagger UI
app.use("/api-docs", swaggerUi.serve, swaggerUi.setup(swaggerDocument));

app.listen(3000, () => {
  console.log("Servidor corriendo en http://localhost:3000");
  console.log("Documentación Swagger en http://localhost:3000/api-docs");
});
