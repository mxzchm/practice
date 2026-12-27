# Занятие 3. Популярные и прибыльные категории товаров

Ноутбук: [03_category_profit.ipynb](../notebooks/03_category_profit.ipynb)

**Бизнес-вопрос:** на какие категории товаров стоит делать упор? Совпадают ли самые
популярные категории с самыми прибыльными, и работает ли принцип Парето
(небольшая доля категорий даёт большую часть денег)?

Используются таблицы `orders`, `order_items`, `products` и `product_category_name_translation`.

## 1. Популярность категорий

Популярность считается по таблице `products`: берутся товары, которые встречаются
в `order_items`, и считается доля каждой категории среди них.

```python
product_rating = (order_items['product_id'].value_counts(normalize=True) * 100).round(2)
product_rating_id = product_rating.index

category_rating = (
    products[products['product_id'].isin(product_rating_id)]['product_category_name']
    .value_counts(normalize=True) * 100
).round(2)
```

Названия категорий переведены на английский через `product_category_name_translation`.

| # | Категория | Доля, % |
|:-:|-----------|:-------:|
| 1 | bed_bath_table | 9.37 |
| 2 | sports_leisure | 8.86 |
| 3 | furniture_decor | 8.22 |
| 4 | health_beauty | 7.56 |
| 5 | housewares | 7.22 |
| 6 | auto | 5.87 |
| 7 | computers_accessories | 5.07 |
| 8 | toys | 4.36 |
| 9 | watches_gifts | 4.11 |
| 10 | telephony | 3.51 |

> **Важно.** Это доля **разных товаров** (артикулов) категории среди проданных хотя бы
> раз, а не доля продаж. Каждый товар в `products` встречается один раз, поэтому
> категория с большим ассортиментом выглядит «популярнее», даже если продаётся реже.

## 2. Прибыльность категорий

Берутся только заказы со статусом `delivered`: отменённые и недоставленные деньги
не приносят. Позиции заказов (`order_items`) соединяются с заказами, товарами и переводом категорий.

```python
delivered_orders = orders[orders['order_status'] == 'delivered']
delivered_orders_items = (
    order_items
    .join(delivered_orders.set_index('order_id'), on='order_id', how='inner')
    .join(products.set_index('product_id'), on='product_id', how='left')
    .join(category_translation.set_index('product_category_name'), on='product_category_name', how='left')
    [['order_id', 'product_id', 'price', 'freight_value', 'product_category_name_english']]
)

delivered_orders_items['profit'] = delivered_orders_items['price'] - delivered_orders_items['freight_value']

category_profit = (
    delivered_orders_items
    .groupby('product_category_name_english')['profit']
    .sum()
    .sort_values(ascending=False)
)
category_profit_share = (category_profit / category_profit.sum() * 100).round(2)
```

«Прибыль» здесь условная: цена товара минус стоимость доставки (`freight_value`).
Себестоимости и комиссий в данных нет, поэтому настоящую прибыль посчитать нельзя.

| # | Категория | Доля прибыли, % |
|:-:|-----------|:---------------:|
| 1 | watches_gifts | 9.82 |
| 2 | health_beauty | 9.69 |
| 3 | bed_bath_table | 7.56 |
| 4 | sports_leisure | 7.28 |
| 5 | computers_accessories | 6.85 |
| 6 | furniture_decor | 5.00 |
| 7 | cool_stuff | 4.86 |
| 8 | auto | 4.49 |
| 9 | housewares | 4.35 |
| 10 | toys | 3.64 |

## 3. Сравнение

| Категория | Место по популярности | Место по прибыли |
|-----------|:---------------------:|:----------------:|
| watches_gifts | 9 | **1** |
| health_beauty | 4 | **2** |
| bed_bath_table | 1 | 3 |
| sports_leisure | 2 | 4 |
| computers_accessories | 7 | 5 |
| furniture_decor | 3 | 6 |
| cool_stuff | вне топ-10 | **7** |
| auto | 6 | 8 |
| housewares | 5 | 9 |
| toys | 8 | 10 |
| telephony | 10 | вне топ-10 |

- Состав топ-10 почти совпадает: из десяти категорий девять общие. Только `telephony`
  есть лишь в списке популярных, а `cool_stuff` лишь в списке прибыльных.
- Порядок заметно отличается. Больше всего выигрывает `watches_gifts`: девятое место по
  популярности и первое по прибыли (4.11% против 9.82%). `health_beauty` поднимается с
  четвёртого места на второе.
- Больше всего теряет `furniture_decor`: третье место по популярности и шестое по прибыли
  (8.22% против 5.00%). Падают и `housewares` (5 → 9) с `bed_bath_table` (1 → 3).

## 4. Принцип Парето

Проверялось, дают ли первые 20% категорий не менее 80% прибыли:

```python
pareto = category_profit_share.head(int(len(category_rating) * 0.2)).sum()
```

Результат: **False (75.36%)**. Первые 20% категорий дают около трёх четвертей прибыли,
то есть распределение близко к принципу Парето, но не дотягивает до 80%.

## Выводы

1. Самые популярные категории не всегда самые прибыльные: `watches_gifts` и
   `health_beauty` приносят больше денег, чем можно ожидать по их месту в популярности.
2. Категории с большим ассортиментом (`furniture_decor`, `housewares`) дают меньше
   прибыли, чем занимаемая ими доля каталога.
3. Деньги сконцентрированы в небольшом числе категорий: первые 20% дают 75.36% прибыли.
   Строго по Парето (80%) это не выполняется, но разница небольшая.

## Ограничения

- **Метрики несопоставимы напрямую.** Популярность это доля разных товаров в каталоге,
  прибыль это деньги от продаж. Точнее было бы сравнивать с долей проданных позиций.
- Популярность считается по всем заказам из `order_items`, а прибыль только по
  доставленным, то есть на разных наборах данных.
- «Прибыль» условная (цена минус доставка), без себестоимости и комиссий.
- Позиции без категории не попадают ни в один рейтинг.
- Число категорий для порога Парето берётся из таблицы популярности (`len(category_rating)`),
  а не из таблицы прибыли.
- Динамика по времени не рассматривалась.

## Что дальше

- Считать популярность по числу проданных позиций доставленных заказов
  (`delivered_orders_items['product_category_name_english'].value_counts(normalize=True)`).
- Считать выручку как сумму `price`, а доставку не вычитать, либо анализировать отдельно.
- Построить накопленную долю (`cumsum`) и посмотреть, сколько категорий нужно для 80% прибыли.
- Посмотреть динамику выручки по месяцам (`dt.to_period('M')`), в том числе по топ-5 категориям.
