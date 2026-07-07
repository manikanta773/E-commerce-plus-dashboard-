import pandas as pd  
#Load Dataset
df=pd.read_csv("Copy of Online Retail.csv",encoding="latin1")  
#Explore Data
print(df.head())
print(df.info())
print(df.describe())
print("first 5 rows:")
print("dataset information:")
print(df.info())
print("missing values:")
print(df.isnull().sum())   
#Data Cleaning
df=df.dropna()
df=df.drop_duplicates()
print("rows after cleaning:",len(df))
#Featue Engineering
df["Revenue"] = df["Quantity"] * df["UnitPrice"]
#TotalRevenue
print("TotalRevenue:",df["Revenue"].sum())
#Save Cleaned DataSet
df.to_csv("cleaned_online_retail.csv",index=False)
df["InvoiceDate"] = pd.to_datetime(df["InvoiceDate"],dayfirst=True,errors="coerce") #Monthly Revenue Analysis
df["Revenue"] = df["Quantity"] * df["UnitPrice"]
df["Month"] = df["InvoiceDate"].dt.to_period("M")
monthly_sales = df.groupby("Month")["Revenue"].sum()
print(monthly_sales)