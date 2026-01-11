#!/bin/bash


function slow() {
  sleep 20;
  echo 'I ran in the background' > completed
}

slow &
backgroundPID=$!
# https://web.archive.org/web/20070210032322/http://unixhelp.ed.ac.uk/scrpt/scrpt2.2.2.html
echo $backgroundPID is the PID of the background task
echo "Done."
# See https://tldp.org/LDP/abs/html/abs-guide.html

# wait until all process IDs known to the invoking shell have terminated and
# exit with a zero exit status
wait

