select Gender, Count(Gender) as TotalCount,
Count(Gender) *100.0/(select Count(*) from stg_churn) as Percentage
from stg_churn
Group by Gender


select Contract, Count(Contract) as TotalCount,
Count(Contract) *100.0/(select Count(*) from stg_churn) as Percentage
from stg_churn
Group by Contract

select Customer_Status, Count(Customer_Status) as TotalCount, Sum(Total_Revenue) as TotalRev,
Sum(Total_Revenue)/(Select Sum(Total_Revenue) from stg_churn) * 100 as RevPercentage
from stg_churn
Group by Customer_Status

select State, Count(State) as TotalCount,
Count(State) * 100.0 / (Select Count(*) from stg_churn) as Percentage
from stg_churn
Group by State
Order by Percentage desc