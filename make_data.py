import pandas as pd, numpy as np
r=np.random.default_rng(42)
prods=pd.DataFrame([("P01","Laptop Stand","Technology",1200,800),("P02","Wireless Mouse","Technology",700,450),
("P03","Keyboard","Technology",1500,1050),("P04","Office Chair","Furniture",6500,5100),("P05","Desk","Furniture",9000,7600),
("P06","Bookcase","Furniture",4800,4100),("P07","Notebook Pack","Office Supplies",300,170),("P08","Pen Set","Office Supplies",250,140),
("P09","Stapler","Office Supplies",180,110)],columns=["ProductID","Product","Category","UnitPrice","UnitCost"])
prods.to_csv("data/product_master.csv",index=False)
oid=1000
for m,name in [(1,"01"),(2,"02"),(3,"03")]:
    rows=[]
    for i in range(120):
        p=prods.iloc[r.integers(len(prods))]; q=int(r.integers(1,8)); d=float(r.choice([0,0.05,0.1,0.2])); oid+=1
        rows.append([f"ORD{oid}",f"2026-{name}-{int(r.integers(1,29)):02d}",str(r.choice(["North","South","East","West"])),
          str(r.choice(["Consumer","Corporate","Home Office"])),p.ProductID,q,p.UnitPrice,d,round(q*p.UnitPrice*(1-d),2)])
    df=pd.DataFrame(rows,columns=["OrderID","OrderDate","Region","Segment","ProductID","Quantity","UnitPrice","Discount","Sales"])
    idx=r.choice(120,12,replace=False)
    df.loc[idx[:4],"Region"]=None; df.loc[idx[4:8],"Discount"]=np.nan; df.loc[idx[8:],"Sales"]=np.nan
    df=pd.concat([df,df.sample(3,random_state=m)])
    df.to_csv(f"data/sales_2026_{name}.csv",index=False)
pd.concat([pd.read_csv(f"data/sales_2026_{n}.csv") for n in ["01","02","03"]]).to_csv("data/superstore_sales.csv",index=False)
pd.DataFrame({"Region":["North","South","East","West"],"Jan":[210000,360000,270000,350000],"Feb":[220000,375000,285000,365000],"Mar":[230000,390000,300000,380000]}).to_csv("data/targets_wide.csv",index=False)
