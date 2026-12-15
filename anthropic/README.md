# Locallista

Find trusted, reviewed local professionals in Amsterdam, Barcelona, Lisbon, Luxembourg, Madrid and Singapore, and see what their services typically cost.

Describe what you need in your own words, in any language: "my sink is leaking", "bridal makeup in Lisbon", "a Spanish tutor for my son in Madrid", "movers next week in Amsterdam". The assistant matches your request to the right Locallista service and shows the top reviewed professionals, each with a review sentence quoted exactly as written by someone who hired them.

## What's included

- **Locallista connector** (`https://www.locallista.com/mcp`): the tools that list Locallista's cities, categories and services, search reviewed businesses, search Locallista's own price guides, and, for signed-in members, share contact details or send a contact request.
- **Skill `find-local-pros`**: tells the assistant when Locallista applies (a job someone needs done, or its price, in one of the six cities) and the order in which to use the search tools.
- **Skill `local-service-prices`**: answers what a service usually costs in one of the six cities from Locallista's published price guide (the `get_service_prices` tool), and offers to find reviewed professionals for the job.
- **Skill `contact-local-pro`**: getting a returned business's contact details, or asking it to get in touch, for signed-in members.

The plugin contains no scripts, hooks or bundled code. It runs nothing on your computer.

## Sectors covered

Home services, beauty and personal care, weddings and events, education and lessons, health and medical, mental health and therapy, legal, financial and administrative, moving and relocation, kids and family, pets, real estate, travel and leisure, wellness, fitness and sports, and business and creative services. Each city has around 200 categories; the live list comes from the connector.

## Data and privacy

- Searching works without signing in. Your request text, the city and the chosen category and services are sent to `www.locallista.com` to find matching professionals.
- Contact details and contact requests need a Locallista account with an active membership. You sign in through Locallista's own sign-in window; the assistant never asks for your password or a code. Each contact counts the same as on the Locallista website, and a contact request is sent only after you say yes.
- The plugin sends data only to `www.locallista.com`. Privacy policy: https://www.locallista.com/en/privacy-policy. Terms: https://www.locallista.com/en/terms-of-service.

## Support

https://www.locallista.com/en/contact
