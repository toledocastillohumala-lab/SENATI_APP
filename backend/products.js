const express = require('express');
const router = express.Router();

// Datos simulados
const products = [
  { id: 1, name: 'Ingeniería de Software', price: 1500.0 },
  { id: 2, name: 'Mecatrónica Industrial', price: 1800.0 },
  { id: 3, name: 'Redes y Seguridad', price: 1600.0 },
  { id: 4, name: 'Diseño Gráfico', price: 1400.0 },
];

router.get('/', (req, res) => {
  res.json(products);
});

module.exports = router;
