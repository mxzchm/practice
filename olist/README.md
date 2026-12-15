# Olist: практика с pandas

Учебный проект, в котором я практикуюсь в `pandas` и анализе данных на открытом датасете
[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).

Каждое занятие — это отдельный ноутбук и короткий разбор с выводами.

## Занятия

| № | Тема | Ноутбук | Разбор |
|---|------|---------|--------|
| 1 | Знакомство с таблицей `orders`; статус заказа и дата доставки | [01_orders_status_delivery.ipynb](notebooks/01_orders_status_delivery.ipynb) | [01_orders_status_delivery.md](docs/01_orders_status_delivery.md) |
| 2 | Опоздание доставки и отзывы клиентов (оценки, слова, триграммы) | [02_delivery_delay_reviews.ipynb](notebooks/02_delivery_delay_reviews.ipynb) | [02_delivery_delay_reviews.md](docs/02_delivery_delay_reviews.md) |

## Датасет

Датасет в репозиторий не входит (папка `data/` в `.gitignore`), его нужно скачать с Kaggle
отдельно и положить в `data/olist_dataset/`. Таблицы датасета:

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

```bash
pip install pandas jupyter
jupyter notebook
```

В ноутбуках путь к данным прописан локально, перед запуском замените его на свой:

```python
DATA_PATH = r"D:\GitHub\practice\olist\data\olist_dataset"
```

## Структура

```
olist/
├── README.md        # описание проекта и список занятий
├── notebooks/       # ноутбуки по занятиям
├── docs/            # разборы и выводы по занятиям
└── sql/             # SQL-запросы
```

## Как добавить новое занятие

1. Положить ноутбук в `notebooks/` с номером в названии (`03_...ipynb`).
2. Написать разбор в `docs/` с тем же названием (`03_....md`).
3. Добавить строку в таблицу «Занятия» выше.
