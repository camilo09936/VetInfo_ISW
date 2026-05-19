require('dotenv').config();
const express = require('express');
const app = express();

app.use((req, res, next) => {
  res.header("Access-Control-Allow-Origin", "http://localhost:5173");
  res.header("Access-Control-Allow-Methods", "GET, POST, PUT, PATCH, DELETE, OPTIONS");
  res.header("Access-Control-Allow-Headers", "Origin, X-Requested-With, Content-Type, Accept, Authorization");
  if (req.method === 'OPTIONS') {
    return res.sendStatus(200);
  }
  next();
});

app.use(express.json());

const sequelize = require('./config/db');
sequelize.sync().then(() => console.log('DB Conectada'));

// Importación de rutas existentes
const routesUsuario = require('./routes/usuario.route');

// Declaración de endpoints existentes
app.use('/Usuarios', routesUsuario);

app.listen(3000, () => {
  console.log('Servidor corriendo en el puerto 3000');
});