const admin = require("firebase-admin/app");
admin.initializeApp();

const actualizarRemoteConfig = require("./actualizar_remote_config.js");
exports.actualizarRemoteConfig = actualizarRemoteConfig.actualizarRemoteConfig;
