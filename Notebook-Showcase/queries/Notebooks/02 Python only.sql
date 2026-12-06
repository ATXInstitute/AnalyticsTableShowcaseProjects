-- @notebook v1

-- %% [markdown]
-- # Python only
--
-- A notebook can be all Python. Each cell runs on its own: **numbers** is handed to **stats** by its name, nothing else carries over.

-- %% [python] name=numbers
-- import random
-- random.seed(42)
-- output = [{'n': i, 'value': round(random.gauss(100, 15), 1)} for i in range(1, 31)]

-- %% [chart] source=numbers type=bar x=n y=value title="Thirty random values"

-- %% [python] name=stats
-- import statistics as st
-- values = numbers['value'].tolist()
-- print('mean', round(st.mean(values), 2), '| stdev', round(st.stdev(values), 2))
-- output = {'measure': ['min', 'mean', 'max'], 'value': [min(values), round(st.mean(values), 2), max(values)]}
