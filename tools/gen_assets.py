# -*- coding: utf-8 -*-
"""生成菜品/套餐占位图（SVG）与演示数据 SQL。不依赖任何第三方库。"""
import os, random, io

BASE = r"D:/苍穹外卖"
IMG_DIR = os.path.join(BASE, "upload", "food")
SQL_PATH = os.path.join(BASE, "sql", "seed_extra.sql")
os.makedirs(IMG_DIR, exist_ok=True)

# 分类主题色
THEME = {
    11: ("#E8F4FF", "#BBDDF5", ["#7FB3D5", "#A9CCE3", "#5499C7"]),   # 酒水
    12: ("#FFF8E7", "#F5E1B8", ["#E8C88A", "#D4A96A", "#F0D9A8"]),   # 主食
    16: ("#FFEDE0", "#F5C6A5", ["#E07A5F", "#F2A07B", "#C85C45"]),   # 烤鱼
    17: ("#FFE9E4", "#F3B8AB", ["#D9534F", "#E8836F", "#B03A36"]),   # 牛蛙
    18: ("#FFF3E0", "#F3D2A5", ["#D9A05B", "#C68B4E", "#EBC58C"]),   # 蒸菜
    19: ("#EDF7E6", "#C6E2B5", ["#6FA85C", "#8DBE74", "#A9CE93"]),   # 时蔬
    20: ("#FFEEE6", "#F5C1A8", ["#E2725B", "#F09B7E", "#C75B47"]),   # 水煮鱼
    21: ("#F1F6F9", "#CFE0E8", ["#8FB3C2", "#AAC7D2", "#6E96A6"]),   # 汤
    13: ("#FFF0E6", "#F7C9A9", ["#E29B5B", "#F0B87E", "#C98243"]),   # 套餐
    15: ("#F3EFFF", "#D6C9F5", ["#9B8BC4", "#B4A6D8", "#7F6FAE"]),   # 商务套餐
}

DISHES = [
    (46, 11, "王老吉", 6), (47, 11, "北冰洋", 4), (48, 11, "雪花啤酒", 4),
    (49, 12, "米饭", 2), (50, 12, "馒头", 1),
    (65, 16, "草鱼2斤", 68), (66, 16, "江团鱼2斤", 119), (67, 16, "鮰鱼2斤", 72),
    (62, 17, "金汤酸菜牛蛙", 88), (63, 17, "香锅牛蛙", 88), (64, 17, "馋嘴牛蛙", 88),
    (58, 18, "清蒸鲈鱼", 98), (59, 18, "东坡肘子", 138), (60, 18, "梅菜扣肉", 58), (61, 18, "剁椒鱼头", 66),
    (54, 19, "清炒小油菜", 18), (55, 19, "蒜蓉娃娃菜", 18), (56, 19, "清炒西兰花", 18), (57, 19, "炝炒圆白菜", 18),
    (51, 20, "老坛酸菜鱼", 56), (52, 20, "经典酸菜鮰鱼", 66), (53, 20, "蜀味水煮草鱼", 38),
    (68, 21, "鸡蛋汤", 4), (69, 21, "平菇豆腐汤", 6),
]

SETMEALS = [
    (1, 13, "蜀味双人餐", 128, "草鱼2斤 + 米饭*2 + 王老吉*2 + 清炒小油菜", [(65, 68, 1), (49, 2, 2), (46, 6, 2), (54, 18, 1)]),
    (2, 13, "招牌四人餐", 258, "江团鱼2斤 + 香锅牛蛙 + 蒜蓉娃娃菜 + 米饭*4", [(66, 119, 1), (63, 88, 1), (55, 18, 1), (49, 2, 4)]),
    (3, 15, "商务简餐", 46, "梅菜扣肉 + 米饭 + 鸡蛋汤", [(60, 58, 1), (49, 2, 1), (68, 4, 1)]),
]


def esc(text):
    return text.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")


def make_svg(name, cat, badge="苍穹外卖"):
    light, mid, blobs = THEME.get(cat, THEME[19])
    rnd = random.Random(sum(ord(c) for c in name))
    parts = []
    parts.append('<svg xmlns="http://www.w3.org/2000/svg" width="640" height="480" viewBox="0 0 640 480">')
    parts.append('<defs><linearGradient id="bg" x1="0" y1="0" x2="1" y2="1">'
                 f'<stop offset="0" stop-color="{light}"/><stop offset="1" stop-color="{mid}"/></linearGradient>'
                 '<radialGradient id="plate" cx="0.4" cy="0.35" r="0.8">'
                 '<stop offset="0" stop-color="#FFFFFF"/><stop offset="1" stop-color="#F2F2F2"/></radialGradient></defs>')
    parts.append('<rect width="640" height="480" fill="url(#bg)"/>')
    # 桌面装饰圆
    for i in range(3):
        cx = 60 + i * 240
        parts.append(f'<circle cx="{cx}" cy="{40 + i * 20}" r="{90 - i * 15}" fill="#FFFFFF" opacity="0.18"/>')
    # 盘子
    parts.append('<ellipse cx="320" cy="250" rx="215" ry="150" fill="#000000" opacity="0.08"/>')
    parts.append('<ellipse cx="320" cy="240" rx="210" ry="145" fill="url(#plate)"/>')
    parts.append('<ellipse cx="320" cy="240" rx="170" ry="112" fill="#FBF7F0" stroke="#EFE6D8" stroke-width="2"/>')
    # 食物块
    for i in range(7):
        a = i * (360 / 7) + rnd.randint(-10, 10)
        import math
        rad = math.radians(a)
        cx = 320 + int(math.cos(rad) * rnd.randint(35, 105))
        cy = 235 + int(math.sin(rad) * rnd.randint(20, 62))
        r = rnd.randint(26, 44)
        color = blobs[i % len(blobs)]
        parts.append(f'<circle cx="{cx}" cy="{cy}" r="{r}" fill="{color}" opacity="0.92"/>')
        parts.append(f'<circle cx="{cx - 8}" cy="{cy - 8}" r="{max(6, r // 3)}" fill="#FFFFFF" opacity="0.35"/>')
    # 辣椒/葱花点缀
    for i in range(6):
        x = rnd.randint(200, 440)
        y = rnd.randint(170, 300)
        parts.append(f'<ellipse cx="{x}" cy="{y}" rx="9" ry="4" fill="#D94F3D" opacity="0.75" transform="rotate({rnd.randint(0,180)} {x} {y})"/>')
    # 品牌标
    parts.append(f'<text x="30" y="52" font-family="Microsoft YaHei, PingFang SC, sans-serif" font-size="20" fill="#8A6D4B" opacity="0.75">{badge}</text>')
    # 菜名
    parts.append(f'<text x="320" y="418" text-anchor="middle" font-family="Microsoft YaHei, PingFang SC, sans-serif" '
                 f'font-size="38" font-weight="bold" fill="#3A2A1A">{esc(name)}</text>')
    parts.append('<rect x="250" y="432" width="140" height="4" rx="2" fill="#C8A165" opacity="0.7"/>')
    parts.append('</svg>')
    return "".join(parts)


def write_svg(filename, svg):
    with io.open(os.path.join(IMG_DIR, filename), "w", encoding="utf-8") as f:
        f.write(svg)


sql = []
sql.append("USE sky_take_out;\n")
sql.append("SET NAMES utf8mb4;\n")
sql.append("DELETE FROM order_detail;\nDELETE FROM orders;\nDELETE FROM shopping_cart;\n")

# 菜品图片
for did, cat, name, price in DISHES:
    fname = f"dish_{did}.svg"
    write_svg(fname, make_svg(name, cat))
    sql.append(f"UPDATE dish SET image='/upload/food/{fname}' WHERE id={did};\n")

# 套餐
for sid, cat, name, price, desc, items in SETMEALS:
    fname = f"setmeal_{sid}.svg"
    write_svg(fname, make_svg(name, cat, "苍穹外卖 · 套餐"))
    sql.append(f"DELETE FROM setmeal WHERE id={sid};\n")
    sql.append("INSERT INTO setmeal (id, category_id, name, price, status, description, image, create_time, update_time, create_user, update_user) "
               f"VALUES ({sid}, {cat}, '{name}', {price}, 1, '{desc}', '/upload/food/{fname}', NOW(), NOW(), 1, 1);\n")
    sql.append(f"DELETE FROM setmeal_dish WHERE setmeal_id={sid};\n")
    for did, dprice, copies in items:
        dname = next(d[2] for d in DISHES if d[0] == did)
        sql.append("INSERT INTO setmeal_dish (setmeal_id, dish_id, name, price, copies) "
                   f"VALUES ({sid}, {did}, '{dname}', {dprice}, {copies});\n")

# 演示用户
sql.append("DELETE FROM user;\n")
sql.append("INSERT INTO user (id, openid, name, phone, sex, id_number, avatar, create_time) VALUES "
           "(1, 'mock_demo', '张小雅', '13800000000', '0', '110101199501011234', '', DATE_SUB(NOW(), INTERVAL 40 DAY));\n")

# 地址
sql.append("DELETE FROM address_book;\n")
sql.append("INSERT INTO address_book (id, user_id, consignee, sex, phone, province_code, province_name, city_code, city_name, "
           "district_code, district_name, detail, label, is_default) VALUES "
           "(1, 1, '张小雅', '0', '13800000000', '110000', '北京市', '110100', '北京市', '110105', '朝阳区', "
           "'望京街道阜通东大街 6 号院 3 号楼 1201', '公司', 1);\n")
sql.append("INSERT INTO address_book (id, user_id, consignee, sex, phone, province_code, province_name, city_code, city_name, "
           "district_code, district_name, detail, label, is_default) VALUES "
           "(2, 1, '张小雅', '0', '13800000000', '110000', '北京市', '110100', '北京市', '110108', '海淀区', "
           "'中关村大街 27 号 8 层', '家', 0);\n")

# 历史订单：近 7 天
import datetime, random as rd
rnd2 = rd.Random(20261103)
dish_map = {d[0]: (d[2], d[3]) for d in DISHES}
order_id = 1
number_seq = 1000
address = "北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201"
today = datetime.date.today()
for day_offset in range(6, -1, -1):
    day = today - datetime.timedelta(days=day_offset)
    order_count = rnd2.randint(3, 6)
    for i in range(order_count):
        number_seq += 1
        number = f"{day.strftime('%Y%m%d')}{number_seq:04d}"
        hour = rnd2.randint(10, 20)
        minute = rnd2.randint(0, 59)
        order_time = f"{day} {hour:02d}:{minute:02d}:00"
        # 今天保留几单进行中，便于演示
        if day_offset == 0 and i == 0:
            status = 2
        elif day_offset == 0 and i == 1:
            status = 3
        elif day_offset == 0 and i == 2:
            status = 4
        elif day_offset == 1 and i == 0:
            status = 6
        else:
            status = 5
        chosen = rnd2.sample(list(dish_map.keys()), rnd2.randint(2, 4))
        detail_rows = []
        amount = 0
        for did in chosen:
            name, price = dish_map[did]
            num = rnd2.randint(1, 2)
            amount += price * num
            detail_rows.append((did, name, price, num))
        amount += 2
        pay_status = 0 if status == 2 else 1
        checkout = order_time
        delivery_time = f"{day} {hour + 1:02d}:{minute:02d}:00" if status == 5 else "NULL"
        sql.append(
            "INSERT INTO orders (id, number, status, user_id, address_book_id, order_time, checkout_time, pay_method, pay_status, "
            "amount, remark, phone, address, user_name, consignee, cancel_reason, rejection_reason, cancel_time, estimated_delivery_time, "
            "delivery_status, delivery_time, pack_amount, tableware_number, tableware_status) VALUES ("
            f"{order_id}, '{number}', {status}, 1, 1, '{order_time}', '{checkout}', 1, {pay_status}, {amount:.2f}, "
            f"'少放辣', '13800000000', '{address}', '张小雅', '张小雅', NULL, NULL, NULL, '{order_time}', 1, "
            f"{'NULL' if delivery_time == 'NULL' else chr(39) + delivery_time + chr(39)}, 2, 2, 1);\n")
        for did, name, price, num in detail_rows:
            sql.append("INSERT INTO order_detail (name, image, order_id, dish_id, setmeal_id, dish_flavor, number, amount) VALUES ("
                       f"'{name}', '/upload/food/dish_{did}.svg', {order_id}, {did}, NULL, NULL, {num}, {price * num:.2f});\n")
        order_id += 1

with io.open(SQL_PATH, "w", encoding="utf-8", newline="\n") as f:
    f.write("".join(sql))

print("images:", len(os.listdir(IMG_DIR)))
print("sql:", SQL_PATH, "orders:", order_id - 1)
