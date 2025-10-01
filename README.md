# Requirements

[x] Must be done in Ruby on Rails
[x] Accept an address as input
[x] Retrieve forecast data for the given address. This should include, at minimum, the current temperature (Bonus points - Retrieve high/low and/or extended forecast)
[x] Display the requested forecast details to the user
[x] Cache the forecast details for 30 minutes for all subsequent requests by zip codes.
[x] Display indicator if result is pulled from cache.


# Future TODOS
- Expand 'address' to street, city, state, zip
- Replace the table layout on locations#show with something more refined.
- I don't like the "@cached" thing I made in the locations_controller for dealing with if the data was cached. Investigate.
- Improve the integration tests as cache is not tested. Did not finish due to time constraints.