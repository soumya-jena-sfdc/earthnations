# RestNation

A small [Express 4](http://expressjs.com/) app that serves country/region data (the same structure as the sample at [`/all`](https://restnation-47b53e1ec557.herokuapp.com/all) on the original Heroku deployment).

**API**

- `GET /` — HTML landing page (Heroku getting-started template)
- `GET /all` — JSON array of all records (from `views/pages/all.json`)
- `GET /name/:name` — JSON array of entries whose `name.common` contains the substring `:name` (case-sensitive, same as the reference app)

This project also works with the [Getting Started on Heroku with Node.js](https://devcenter.heroku.com/articles/getting-started-with-nodejs) article.

## Running Locally

Make sure you have [Node.js](http://nodejs.org/) and the [Heroku CLI](https://cli.heroku.com/) installed.

```sh
$ cd restnations   # or your clone directory
$ npm install
$ npm start
```

Your app should now be running on [localhost:5001](http://localhost:5001/) (or the `PORT` you set). Try [http://localhost:5001/all](http://localhost:5001/all).

## Deploying to Heroku (your own app, full access)

**Full access** on Heroku means you are the [app owner](https://devcenter.heroku.com/articles/collaboration) (or a collaborator with the permissions you need). Create a new app under *your* Salesforce [Heroku account](https://id.heroku.com/login) and push this repo; you will own billing, config vars, and collaborators.

1. [Install the Heroku CLI](https://devcenter.heroku.com/articles/heroku-cli) and run `heroku login`.
2. From this directory: `heroku create your-app-name` (or create an empty app in the [dashboard](https://dashboard.heroku.com/) and note its name).
3. `git push heroku main` (or `master`, matching your default branch).
4. `heroku open` and visit `/all` to verify.

**Script (uses a dedicated remote so your existing `heroku` remotes are unchanged):** after `heroku login`, from the repo root run one of:

- `bash scripts/deploy-heroku.sh your-unique-app-name` (works without changing permissions), or
- `chmod +x scripts/deploy-heroku.sh` once, then `./scripts/deploy-heroku.sh your-unique-app-name`

To use a Git remote name other than `heroku`, run: `heroku git:remote -a your-app-name` after login.

## Deploying to Heroku (original tutorial notes)

Using resources for this example app counts towards your usage. [Delete your app](https://devcenter.heroku.com/articles/heroku-cli-commands#heroku-apps-destroy) and [database](https://devcenter.heroku.com/articles/heroku-postgresql#removing-the-add-on) as soon as you are done experimenting to control costs.

By default, apps use Eco dynos if you are subscribed to Eco. Otherwise, it defaults to Basic dynos. The Eco dynos plan is shared across all Eco dynos in your account and is recommended if you plan on deploying many small apps to Heroku. Learn more about our low-cost plans [here](https://blog.heroku.com/new-low-cost-plans).

Eligible students can apply for platform credits through our new [Heroku for GitHub Students program](https://blog.heroku.com/github-student-developer-program).

```
$ heroku create
$ git push heroku main
$ heroku open
```
or

[![Deploy to Heroku](https://www.herokucdn.com/deploy/button.svg)](https://heroku.com/deploy)

## Documentation

For more information about using Node.js on Heroku, see these Dev Center articles:

- [Getting Started on Heroku with Node.js](https://devcenter.heroku.com/articles/getting-started-with-nodejs)
- [Heroku Node.js Support](https://devcenter.heroku.com/articles/nodejs-support)
- [Node.js on Heroku](https://devcenter.heroku.com/categories/nodejs)
- [Best Practices for Node.js Development](https://devcenter.heroku.com/articles/node-best-practices)
- [Using WebSockets on Heroku with Node.js](https://devcenter.heroku.com/articles/node-websockets)
