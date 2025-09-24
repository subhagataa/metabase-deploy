FROM metabase/metabase:latest

# Use the port Render assigns via $PORT
ENV MB_JETTY_PORT=$PORT

EXPOSE $PORT

# Entry point is default for Metabase
