import pandas as pd #BAR CHART
import matplotlib.pyplot as plt
df=pd.read_csv("Copy of Online Retail.csv",encoding="latin1")
df["Revenue"] = df["Quantity"] * df["UnitPrice"]
top10 = df.groupby("Description")["Revenue"].sum().sort_values(ascending=False).head(10)
plt.figure(figsize=(10,5))
plt.bar(top10.index,top10.values)
plt.title("top10 products by revenue")
plt.xlabel("product")
plt.ylabel("revenue")
plt.xticks(rotation=90)
plt.savefig("bar_chart.png")
plt.show()
import pandas as pd  #PIE CHART 
import matplotlib.pyplot as plt
df=pd.read_csv("Copy of Online Retail.csv",encoding="latin1")
df["Revenue"] = df["Quantity"]*df["UnitPrice"]
top5=df.groupby("Country")["Revenue"].sum().sort_values(ascending=False).head(5)
plt.figure(figsize=(7,7))
plt.pie(top5,labels=top5.index,autopct="%1.1f%%")
plt.title("Top 5 Countries by Revenue")
plt.show()
import pandas as pd  #LINE CHART
import matplotlib.pyplot as plt
df=pd.read_csv("Copy of Online Retail.csv",encoding="latin1")
df["InvoiceDate"]=pd.to_datetime(df["InvoiceDate"],dayfirst=True,errors="coerce")
df["Revenue"]=df["Quantity"] * df["UnitPrice"]
df["Month"]=df["InvoiceDate"].dt.to_period("M")
monthly_sales=df.groupby("Month")["Revenue"].sum()
plt.figure(figsize=(10,5))
plt.plot(monthly_sales.index.astype(str),monthly_sales.values,marker="o")
plt.title("MonthlyRevenue")
plt.xlabel("Month")
plt.ylabel("Revenue")
plt.xticks(rotation=45)
plt.savefig("linechart.png")
plt.show()
import pandas as pd  #HISTOGRAM
import matplotlib.pyplot as plt
df=pd.read_csv("Copy of Online Retail.csv",encoding="latin1")
plt.figure(figsize=(8,5))
plt.hist(df["UnitPrice"],bins=30)
plt.title("Distribution of unit price")
plt.xlabel("unit price")
plt.ylabel("Frequency")
plt.savefig("histogram.png")
plt.show()
