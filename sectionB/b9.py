from pathlib import Path
from pyspark.sql import SparkSession, functions as F

ROOT = Path(__file__).resolve().parent
spark = (SparkSession.builder
         .appName("ExamB9")
         .master("local[*]")
         .getOrCreate())
sales = (spark.read.option("header", True).option("inferSchema", True)
         .csv(str(ROOT / "sales.csv")))

print("B9(i) — Total quantity for UPI by city:")
upi_totals = (sales
               .filter(F.col("payment") == "UPI")
               .groupBy("city")
               .agg(F.sum("qty").alias("total_qty"))
               .orderBy(F.desc("total_qty"), F.asc("city")))
upi_totals.show(truncate=False)

print("B9(ii) — Rows with bulk='Yes':")
with_bulk = (sales.withColumn(
    "payment", F.coalesce(F.col("payment"), F.lit("Unknown"))
).withColumn(
    "bulk", F.when(F.col("qty") >= 2, F.lit("Yes")).otherwise(F.lit("No"))
))
with_bulk.show(truncate=False)
bulk_yes_count = with_bulk.filter(F.col("bulk") == "Yes").count()
print("bulk='Yes' row count:", bulk_yes_count)
spark.stop()
