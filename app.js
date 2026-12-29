const { exec } = require("child_process");

// Intentionally unsafe (assignment test): input reaches a shell command
function ping(host) {
  exec("ping -c 1 " + host);
}
module.exports = ping;
