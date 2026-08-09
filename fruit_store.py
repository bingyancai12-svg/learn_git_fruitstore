# ==========================================
# 🍎 新鮮水果店 (Fruit Store) - 夏季大促銷
# ==========================================

inventory = {
    "Apple": {"price": 55, "stock": 100},
    "Banana": {"price": 16, "stock": 50},
    "Mango": {"price": 72, "stock": 30},
    "Pineapple": {"price": 58, "stock": 25},
    "Watermelon": {"price": 120, "stock": 15},  # <-- [NEW] 新增西瓜
}


def list_fruits():
    print("\n=== 🍉 夏季清涼大促銷 (全品項 9 折) ===")
    for name, info in inventory.items():
        print(f"品項: {name:<10} | 特價: ${info['price']:<4} | 庫存: {info['stock']}")
    print("=======================================\n")


def add_stock(fruit_name, quantity):
    if fruit_name in inventory:
        inventory[fruit_name]["stock"] += quantity
        print(
            f"✅ 已幫 {fruit_name} 追加庫存 {quantity} 個！目前總庫存: {inventory[fruit_name]['stock']}"
        )
    else:
        print(f"⚠️ 找不到品項 {fruit_name}，請先將其上架！")


def sell_fruit(fruit_name, quantity):
    if fruit_name in inventory:
        if inventory[fruit_name]["stock"] >= quantity:
            inventory[fruit_name]["stock"] -= quantity
            total_price = inventory[fruit_name]["price"] * quantity
            print(f"💰 成功賣出 {quantity} 個 {fruit_name}！總收銀: ${total_price}")
        else:
            print(f"⚠️ {fruit_name} 庫存不足！目前僅剩: {inventory[fruit_name]['stock']}")
    else:
        print(f"⚠️ 店裡沒有賣 {fruit_name}！")


if __name__ == "__main__":
    list_fruits()
