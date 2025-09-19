const express = require('express');
const cors = require('cors');
const app = express();

// Asegúrate que los archivos están en la misma carpeta que este archivo (app.js)
const productsRoutes = require('./products'); // ./products.js
const cartRoutes = require('./cart');         // ./cart.js

app.use(cors());
app.use(express.json());

app.use('/products', productsRoutes);
app.use('/cart', cartRoutes);

const PORT = 3000;
app.listen(PORT, () => {
  console.log(`Servidor backend ejecutándose en http://localhost:${PORT}`);
});
