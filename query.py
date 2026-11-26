import pandas as pd

results = pd.read_csv('results.csv')
goalscorers = pd.read_csv('goalscorers.csv')
shootouts = pd.read_csv('shootouts.csv')

#Create a query that calculates the average number of goals per game between 1900 and 2000.
results['date'] = pd.to_datetime(results['date'])
filtered_df = results[results['date'].dt.year.between(1900, 2000)]
avg_goals = (filtered_df['home_score'] + filtered_df['away_score']).mean()

print(f"Average goals per game (1900–2000): {avg_goals:.2f}")

# Count wins per country and sort alphabetically by country name
wins_by_country = shootouts['winner'].value_counts().sort_index()

print(wins_by_country)
