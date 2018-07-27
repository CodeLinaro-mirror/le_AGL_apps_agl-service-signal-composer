#!/bin/sh -x

BINDER=$(command -v afb-daemon)
CLIENT=$(command -v afb-client-demo)
AFBTEST="$(pkg-config --variable libdir afb-test)/aft.so"
PROCNAME="aft-signal-composer"
PORT=1234
TOKEN=
LOGPIPE="test.log"
[ "$1" ] && BUILDDIR="$1" || exit 1

[ ! -p $LOGPIPE ] && mkfifo $LOGPIPE

pkill $PROCNAME

${BINDER} --name="${PROCNAME}" \
--port="${PORT}" \
--roothttp=. \
--tracereq=common \
--token=${TOKEN} \
--workdir="${BUILDDIR}/package" \
--binding='/home/cmall/git/txc-demo/binding/build/afb-txc-binding.so' \
--binding="lib/afb-signal-composer.so" \
--binding="$AFBTEST" \
--call="testSignal-composer/launch_all_tests:{}" \
-vvv > ${LOGPIPE} 2>&1 &

while read -r line
do
	[ "$(echo "${line}" | grep 'NOTICE: Browser URL=')" ] && break
done < ${LOGPIPE}

${CLIENT} ws://localhost:${PORT}/api?token=${TOKEN} testSignal-composer exit
rm -f ${LOGPIPE}