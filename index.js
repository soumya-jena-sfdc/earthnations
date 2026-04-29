const express = require('express')
const path = require('path')

const all = require('./views/pages/all.json');

const PORT = process.env.PORT || 5001

express()
  .use(express.static(path.join(__dirname, 'public')))
  .set('views', path.join(__dirname, 'views'))
  .set('view engine', 'ejs')
  .get('/', (req, res) => res.render('pages/index'))
  .get('/all', (req, res) => res.json(all))
  .get('/name/:name', (req, res) => {
    let filtered = all.filter(collection => {
      return collection.name.common.indexOf(req.params.name) > -1;
    });
    res.json(filtered);
  }
  )
  .listen(PORT, () => console.log(`Listening on ${PORT}`))
