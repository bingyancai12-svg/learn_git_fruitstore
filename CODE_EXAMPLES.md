# 🍎 Git -> GitHub 水果店程式碼範例庫 (Code Examples)

本檔案為實戰營各個 Level 的 `fruit_store.py` 程式碼對照範例。
當你在 `README.md` 中進行任務時，可以直接來此複製對應關卡的程式碼，貼入你的 `fruit_store.py` 檔案中存檔，並用 Git 進行版控！

---

## 🟢 [Level 1 - 初版程式碼範例]
適用於 **任務 1.2：建立水果店程式並提交初次紀錄**。
請全選複製以下程式碼，貼到你的 `fruit_store.py` 檔案中：

```python
# ==========================================
# 🍎 新鮮水果店 (Fruit Store) - 初版庫存系統
# ==========================================

inventory = {
    "Apple": {"price": 50, "stock": 100},
    "Banana": {"price": 20, "stock": 50},
}


def list_fruits():
    print("\n=== 🍎 新鮮水果店庫存列表 ===")
    for name, info in inventory.items():
        print(f"品項: {name:<10} | 價格: ${info['price']:<4} | 庫存: {info['stock']}")
    print("===============================\n")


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
    # 測試執行顯示列表
    list_fruits()
```

---

## 🟡 [Level 1 - 修改香蕉價格]
適用於 **任務 1.3：體驗修改與查看差異 (Diff)**。
你可以直接在 `fruit_store.py` 中將 `"Banana"` 的 `"price"` 由 `20` 改為 `18`，或是參考下方字典片段：

```python
inventory = {
    "Apple": {"price": 50, "stock": 100},
    "Banana": {"price": 18, "stock": 50},  # <-- 這裡從 20 改成了 18！
}
```

---

## 🔵 [Level 2 - 新增熱帶水果]
適用於 **任務 2.2：在上架熱帶水果** (位於 `feature/add-tropical-fruits` 分支)。
請複製以下完整的程式碼覆蓋原本的 `fruit_store.py`：

```python
# ==========================================
# 🍎 新鮮水果店 (Fruit Store) - 熱帶水果系列
# ==========================================

inventory = {
    "Apple": {"price": 50, "stock": 100},
    "Banana": {"price": 18, "stock": 50},
    "Mango": {"price": 80, "stock": 30},  # <-- [NEW] 新增芒果
    "Pineapple": {"price": 65, "stock": 25},  # <-- [NEW] 新增鳳梨
}


def list_fruits():
    print("\n=== 🏝️ 熱帶風情水果店庫存列表 ===")
    for name, info in inventory.items():
        print(f"品項: {name:<10} | 價格: ${info['price']:<4} | 庫存: {info['stock']}")
    print("===================================\n")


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
```

---

## 🟣 [Level 5 - 衝突解決後的最終協議版]
適用於 **任務 5.4：手動拆除衝突炸彈**。
當你與同事小明發生衝突時，手動將衝突標記刪除並折衷把 `Apple` 的價格訂為 `58`：

```python
inventory = {
    "Apple": {"price": 58, "stock": 100},  # <-- 解決衝突後的最終定價！
    "Banana": {"price": 18, "stock": 50},
    "Mango": {"price": 80, "stock": 30},
    "Pineapple": {"price": 65, "stock": 25},
    "Watermelon": {"price": 120, "stock": 15},  # <-- 這是小明在 Level 4 幫忙加的西瓜
}
```
