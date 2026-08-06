const functions = require("firebase-functions");
const admin = require("firebase-admin");

exports.actualizarRemoteConfig = functions.https.onCall(
  async (data, context) => {
    const debugLogs = [];
    try {
      debugLogs.push("🔍 Inicio de ejecución de actualizarRemoteConfig");
      debugLogs.push(`🔔 raw data: ${JSON.stringify(data)}`);

      const wrapper =
        data.configValues != null
          ? data
          : data.data?.configValues != null
            ? data.data
            : data;

      const cfg = wrapper.configValues != null ? wrapper.configValues : wrapper;
      debugLogs.push(`✉️ cfg a procesar: ${JSON.stringify(cfg)}`);

      if (!context.auth) {
        debugLogs.push("⛔ Usuario no autenticado");
        console.log(debugLogs);
        throw new functions.https.HttpsError(
          "unauthenticated",
          "Debes iniciar sesión para actualizar la configuración.",
        );
      }
      const uid = context.auth.uid;
      debugLogs.push(`✅ Usuario autenticado: ${uid}`);

      const keyMap = {
        pagosConTarjeta: "pagosConTarjeta",
        accountSidTwilio: "accountSid_Twilio",
        authTokenTwilio: "authToken_Twilio",
        serviceSidTwilio: "serviceSid_Twilio",
        verificacionConTwilio: "verificacionConTwilio",
        paqueteriaHabilitada: "paqueteriaHabilitada",
        numeroEmergencias: "numeroEmergencias",
        distanceFilter: "distanceFilter",
        porcentajeServicios: "porcentajeServicios",
        radioNotificacion: "radioNotificacion",
        numeroSoporte: "numeroSoporte",
        negociacionPrecio: "negociacionPrecio",
        radioBuscadorDireccion: "radioBuscadorDireccion",
        nombreApp: "nombreApp",
        ISO: "ISO",
        currency: "currency",
        oneSignalAppId: "oneSignalAppId",
        restApiKeyOneSignal: "restApiKeyOneSignal",
        IdChannelOneSignal: "IdChannelOneSignal",
        urlpoliticas: "urlpoliticas",
      };

      const updates = {};
      for (const [incomingKey, paramKey] of Object.entries(keyMap)) {
        if (cfg[incomingKey] != null) {
          updates[paramKey] = cfg[incomingKey].toString();
          debugLogs.push(
            `✏️ ${incomingKey} → "${paramKey}" = "${updates[paramKey]}"`,
          );
        }
      }
      if (Object.keys(updates).length === 0) {
        debugLogs.push("⚠️ No hay parámetros válidos en el payload");
        console.log(debugLogs);
        throw new functions.https.HttpsError(
          "invalid-argument",
          `Envía al menos una de estas claves camelCase: ${Object.keys(keyMap).join(", ")}`,
        );
      }
      debugLogs.push(`✅ A actualizar: ${Object.keys(updates).join(", ")}`);

      debugLogs.push("☁️ Obteniendo plantilla Remote Config...");
      const template = await admin.remoteConfig().getTemplate();
      for (const [paramKey, value] of Object.entries(updates)) {
        template.parameters[paramKey] = {
          defaultValue: { value },
          description: `Actualizado desde app por ${uid}`,
        };
      }
      debugLogs.push("🔍 Validando plantilla...");
      const validated = await admin.remoteConfig().validateTemplate(template);
      debugLogs.push("🚀 Publicando plantilla...");
      await admin.remoteConfig().publishTemplate(validated);
      debugLogs.push("✅ Publicado con éxito");

      debugLogs.push("📔 Registrando cambios en Firestore...");
      await admin
        .firestore()
        .collection("remoteConfigChanges")
        .add({
          updatedBy: uid,
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
          changes: Object.entries(updates).map(([paramKey, newValue]) => ({
            paramKey,
            newValue,
          })),
        });
      debugLogs.push("✅ Registro completado");

      console.log(debugLogs);
      return {
        success: true,
        updatedKeys: Object.keys(updates),
        message: `Se actualizaron: ${Object.keys(updates).join(", ")}`,
      };
    } catch (err) {
      console.error("❗ Error en actualizarRemoteConfig:", err);
      if (err instanceof functions.https.HttpsError) throw err;
      throw new functions.https.HttpsError("internal", err.message);
    }
  },
);
