const { execFile } = require("child_process");

// Fixed: no shell, and the input is validated
function ping(host) {
  if (!/^[a-zA-Z0-9][a-zA-Z0-9.-]*$/.test(host)) throw new Error("Invalid host");
  execFile("ping", ["-c", "1", host]);
}
module.exports = ping;
