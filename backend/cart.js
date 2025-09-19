const express = require('express');
const router = express.Router();

let cart = [];

// GET carrito actual
router.get('/', (req, res) => {
  res.json(cart);
});

// POST agregar al carrito
router.post('/add', (req, res) => {
  const { id, quantity } = req.body;
  if (!id || !quantity) {
    return res.status(400).json({ message: 'ID y cantidad requeridos' });
  }

  const existing = cart.find(item => item.id === id);
  if (existing) {
    existing.quantity += quantity;
  } else {
    const productDB = getProductById(id);
    if (productDB) {
      cart.push({ ...productDB, quantity });
    } else {
      return res.status(404).json({ message: 'Producto no encontrado' });
    }
  }

  res.json({ message: 'Producto agregado al carrito' });
});

// POST finalizar compra
router.post('/checkout', (req, res) => {
  cart = []; // Vacía el carrito
  res.json({ message: 'Compra realizada con éxito' });
});

function getProductById(id) {
  const products = [
    { id: 1, name: 'Ingeniería de Software', price: 1500.0 },
    { id: 2, name: 'Mecatrónica Industrial', price: 1800.0 },
    { id: 3, name: 'Redes y Seguridad', price: 1600.0 },
    { id: 4, name: 'Diseño Gráfico', price: 1400.0 },
  ];
  return products.find(p => p.id === id);
}

module.exports = router;
