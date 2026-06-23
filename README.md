# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...


generate controller
```
rails g controller welcome index
```
generate a complete feature

```
rails g scaffold BlogPost
```

```
rails g migration AddTitleToWikiPost title:string
```

## Solución de problemas (Troubleshooting)

### `rails console` (`rails c`) falla con `cannot load such file -- fiddle/import (LoadError)`

A partir de **Ruby 4.0.0**, la gema `fiddle` dejó de formar parte de las gemas por
defecto. En Windows, la consola de Rails carga IRB → `reline`, que necesita
`fiddle/import`; al no encontrarlo lanza un `LoadError` y la consola no abre.

**Solución:** agregar `fiddle` al Gemfile (ya incluido en el grupo
`:development, :test`) y reinstalar:

```
gem "fiddle"
```

```
bundle install
```

> Nota: los avisos `VIPS-WARNING ... vips-*.dll` provienen de libvips
> (`image_processing`) y no afectan a la consola.


run for insert via command

```
rails c
```

```
rails active_storage:install
```
