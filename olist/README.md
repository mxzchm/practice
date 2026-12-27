# Olist: анализ бразильского маркетплейса

Учебный проект на открытом датасете
[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).

## Занятия

| № | Тема | Ноутбук | Разбор |
|---|------|---------|--------|
| 1 | Знакомство с таблицей `orders`: статус заказа и дата доставки | [ноутбук](notebooks/01_orders_status_delivery.ipynb) | [разбор](docs/01_orders_status_delivery.md) |
| 2 | Опоздания и отзывы: оценки, слова, триграммы | [ноутбук](notebooks/02_delivery_delay_reviews.ipynb) | [разбор](docs/02_delivery_delay_reviews.md) |
| 3 | Популярные и прибыльные категории товаров, принцип Парето | [ноутбук](notebooks/03_marketplace_revenue.ipynb) | [разбор](docs/03_category_profit.md) |
| 4 | Продуктовый анализ на SQL: опоздания, оценки и повторные покупки | [ноутбук](notebooks/04_delivery_delay_reviews_1.ipynb) | [отчёт](docs/04_delivery_delay_reviews_1.md) |

## Датасет

Таблицы датасета:

- `olist_customers_dataset.csv` — клиенты
- `olist_orders_dataset.csv` — заказы
- `olist_order_items_dataset.csv` — товарные позиции заказов
- `olist_order_payments_dataset.csv` — платежи
- `olist_order_reviews_dataset.csv` — отзывы
- `olist_products_dataset.csv` — товары
- `olist_sellers_dataset.csv` — продавцы
- `olist_geolocation_dataset.csv` — геолокация
- `product_category_name_translation.csv` — перевод названий категорий

## Запуск

1. Скачайте датасет с Kaggle. Данные в репозиторий не входят.
2. Установите библиотеки: `pip install pandas matplotlib duckdb jupyter`.
3. Положите CSV-файлы в `data/` (так их читает занятие 4).
4. В занятиях 1–3 путь к данным прописан локально, замените его на свой.

## Структура

```
olist/
├── README.md    # описание проекта
├── notebooks/   # ноутбуки
├── docs/        # разборы и отчёты
├── sql/         # SQL-запросы
├── images/      # графики
└── data/        # датасет (не хранится в репозитории)
```

## Как добавить новое занятие

1. Положить ноутбук в `notebooks/` с номером в названии (`05_...ipynb`).
2. Написать разбор в `docs/` с тем же названием (`05_....md`).
3. Добавить строку в таблицу «Занятия» выше.

Источник данных: Olist, лицензия CC BY-NC-SA 4.0.
