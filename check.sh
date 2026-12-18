#!/bin/bash

if [ ! -f config.env ]; then
    echo "ERROR: config.env not found" >&2
    exit 1
fi

if ! grep -q '^APP_ENV=' config.env; then
    echo "ERROR: APP_ENV not found in config.env" >&2
    exit 1
fi

echo "OK"
exit 0