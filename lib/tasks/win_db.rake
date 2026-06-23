# Windows-safe equivalent of `rails db:reset`.
#
# Background: on Windows you cannot delete a file that still has an open
# handle. During `db:drop`, Rails opens a connection to the SQLite database
# and the handle is not released before `File.delete` runs, so `db:drop`
# (and therefore `db:reset`) fails with:
#
#   Errno::EACCES: Permission denied @ apply2files - .../development.sqlite3
#
# This task disconnects all connections first, deletes the SQLite files for
# the current environment manually, then recreates + loads schema + seeds,
# mirroring what `db:reset` does (db:drop + db:setup).
#
# Usage:  bin/rails db:winreset
namespace :db do
  desc "Windows-safe db:reset (deletes SQLite files manually to avoid EACCES)"
  task winreset: :environment do
    # Release any open handles so Windows allows the files to be deleted.
    ActiveRecord::Base.connection_handler.clear_all_connections! rescue nil

    ActiveRecord::Base.configurations
                      .configs_for(env_name: Rails.env)
                      .each do |db_config|
      path = db_config.database
      next unless path&.end_with?(".sqlite3")

      # Delete the db file plus its -wal / -shm companions if present.
      Dir.glob("#{path}*").each do |file|
        File.delete(file)
        puts "Deleted #{file}"
      end
    end

    Rake::Task["db:create"].invoke
    Rake::Task["db:schema:load"].invoke
    Rake::Task["db:seed"].invoke
    puts "db:winreset complete."
  end
end
