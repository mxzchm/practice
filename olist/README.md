# Olist: знакомство с pandas на таблице заказов

Учебный ноутбук, в котором я практикуюсь в `pandas` на открытом датасете
[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).

Ноутбук: [`notebooks/olist.ipynb`](notebooks/olist.ipynb)

## Что внутри

1. **Знакомство с данными** — базовый осмотр таблицы `orders`.
2. **Мини-анализ** — как связаны статус заказа и дата его доставки клиенту.

## Запуск

Нужны `Python 3`, `pandas` и `jupyter`:

```bash
pip install pandas jupyter
jupyter notebook notebooks/olist.ipynb
```

Датасет в репозиторий не входит — его нужно скачать с Kaggle отдельно.
В ноутбуке путь к файлу прописан локально, перед запуском замените его на свой:

```python
orders = pd.read_csv(r"D:\GitHub\olist\data\olist_dataset\olist_orders_dataset.csv")
```

## 1. Знакомство со средой

Первичный осмотр таблицы `orders` (колонки: `order_id`, `customer_id`, `order_status`,
`order_purchase_timestamp`, `order_approved_at`, `order_delivered_carrier_date`,
`order_delivered_customer_date`, `order_estimated_delivery_date`).

Использованные приёмы:

| Задача | Код |
|---|---|
| Первые строки | `orders.head(10)` |
| Размер таблицы | `orders.shape` |
| Список столбцов | `orders.columns.tolist()` |
| Типы данных | `orders.dtypes` |
| Занимаемая память | `orders.memory_usage(deep=True).sum()` |
| Пропуски по столбцам | `orders.isna().sum()` |
| Полные дубликаты строк | `orders.duplicated().sum()` |
| Уникальные значения и дубликаты в столбце | `orders['order_id'].nunique()`, `orders['order_id'].duplicated().sum()` |
| Доли категорий | `orders['order_status'].value_counts(normalize=True) * 100` |
| Самое частое значение | `orders['order_status'].mode()[0]` |

## 2. Анализ: статус заказа и дата доставки

**Вопрос:** пропуски в `order_delivered_customer_date` — это сбой данных или закономерность?

### Первичные наблюдения

- Самый частый статус заказа — `delivered` (доставлен).
- Доля `delivered` — **97.02%**.
- Доля `canceled` — около **0.63%**.
- Дата доставки клиенту отсутствует в **2.98%** строк.

Доля пропусков (2.98%) почти равна доле заказов со статусом, отличным от `delivered`
(100% − 97.02% = 2.98%). Отсюда **гипотеза**: пропуски — не сбой, а заказы, которые
не были доставлены или ещё не доставлены.

### Проверка гипотезы

Сравниваем два множества строк: заказы со статусом не `delivered` и заказы без даты доставки.

```python
isnt_delivered_orders = orders[orders['order_status'] != 'delivered']
null_delivered_date_orders = orders[orders['order_delivered_customer_date'].isna()]
matches = isnt_delivered_orders[
    isnt_delivered_orders['order_id'].isin(null_delivered_date_orders['order_id'])
]

print(len(matches) / len(isnt_delivered_orders))        # 0.9980
print(len(matches) / len(null_delivered_date_orders))   # 0.9973
```

| Метрика | Значение |
|---|---|
| Доля недоставленных заказов, у которых нет даты доставки | 99.80% |
| Доля заказов без даты доставки, которые действительно не `delivered` | 99.73% |

Множества совпадают почти полностью — **гипотеза подтвердилась**.

### Исключения

Расхождения составляют сотые доли процента, но их полезно изучить.

**1. Не `delivered`, но дата доставки есть — 6 строк.**

```python
date_without_delivered = isnt_delivered_orders[
    ~isnt_delivered_orders['order_id'].isin(null_delivered_date_orders['order_id'])
]
```

Во всех шести случаях заказ отменён, но дата доставки клиенту указана. Это выглядит
странно: возможно, отмена произошла уже после отправки или доставки (например, возврат),
но по самим данным это не проверить.

**2. `delivered`, но даты доставки нет — 8 строк.**

```python
delivered_without_date = orders[
    (orders['order_status'] == 'delivered') & (orders['order_delivered_customer_date'].isna())
]
```

Здесь возможна проблема с фиксацией доставки: клиент мог получить заказ, но
событие получения не было записано в систему, либо он мог получить его до доставки на указанный адрес(?), например в сортировочном центре, хотя всё это требует дополнительной проверки с привлечением других таблиц датасета.

### Вывод

Пропуски в `order_delivered_customer_date` в основном (≈99.7%) объясняются статусом
заказа и не являются дефектом данных. Небольшое число аномалий (6 + 8 строк) стоит
учитывать при дальнейшей работе: например, при расчёте сроков доставки не опираться
только на статус или только на наличие даты, а проверять оба признака.

## Что дальше

- Посмотреть на 6 + 8 аномальных заказов подробнее (остальные даты, отзывы, платежи).
- Разобрать распределение остальных статусов (`shipped`, `unavailable`, `invoiced` и др.).
- Подключить остальные таблицы датасета (`order_items`, `order_payments`, `order_reviews` и т. д.).
