export function orderTotal(items) {
  return items.reduce((s, i) => s + i.price * i.quantity, 0);
}
