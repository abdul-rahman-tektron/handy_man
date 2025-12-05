// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a es locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'es';

  static String m0(days) => "Hace ${days} días";

  static String m1(email) => "Confirma escribiendo ${email} a continuación.";

  static String m2(date) => "Tiempo estimado del servicio para ${date}";

  static String m3(id) => "#{${id}}";

  static String m4(section) =>
      "Puedes seguir el progreso en la sección ${section} en cualquier momento.";

  static String m5(jobId) => "#${jobId}";

  static String m6(count) => "(x${count})";

  static String m7(amount) => "PAGAR ${amount}";

  static String m8(min, max) => "Rango de precios: AED ${min} - AED ${max}";

  static String m9(id) => "ID de cotización: ${id}";

  static String m10(count) => "${count} calificaciones y reseñas";

  static String m11(date) => "Fecha solicitada: ${date}";

  static String m12(seconds) => "Reenvío disponible en ${seconds}s";

  static String m13(count) => "${count} reseñas";

  static String m14(count) => "(${count})";

  static String m15(count) => "${count} proveedores seleccionados";

  static String m16(name) => "Llamar - ${name}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "about": MessageLookupByLibrary.simpleMessage("Acerca de"),
        "addFeedback":
            MessageLookupByLibrary.simpleMessage("Agregar comentario"),
        "addMediaOptional": MessageLookupByLibrary.simpleMessage(
            "Añadir foto/vídeo (opcional)"),
        "applyFilter": MessageLookupByLibrary.simpleMessage("Aplicar filtro"),
        "backToDashboard":
            MessageLookupByLibrary.simpleMessage("Volver al Panel"),
        "backToServices":
            MessageLookupByLibrary.simpleMessage("Volver a Servicios"),
        "beforeAfterImages": MessageLookupByLibrary.simpleMessage(
            "Imágenes del antes y después"),
        "billing": MessageLookupByLibrary.simpleMessage("Facturación"),
        "blockColon": MessageLookupByLibrary.simpleMessage("Bloque:"),
        "bookingIdColon":
            MessageLookupByLibrary.simpleMessage("ID de reserva:"),
        "bookings": MessageLookupByLibrary.simpleMessage("Reservas"),
        "buildingColon": MessageLookupByLibrary.simpleMessage("Edificio:"),
        "categories": MessageLookupByLibrary.simpleMessage("Categorías"),
        "category": MessageLookupByLibrary.simpleMessage("Categoría"),
        "changeLanguage":
            MessageLookupByLibrary.simpleMessage("Cambiar idioma"),
        "changeLanguageTo":
            MessageLookupByLibrary.simpleMessage("Cambiar idioma -"),
        "changeOrCancelGoToHistory": MessageLookupByLibrary.simpleMessage(
            "Para cambiar o cancelar, ve al Historial de reservas"),
        "changePassword":
            MessageLookupByLibrary.simpleMessage("Cambiar contraseña"),
        "changePasswordDescription": MessageLookupByLibrary.simpleMessage(
            "Para mayor seguridad, usa mayúsculas/minúsculas, números y caracteres especiales."),
        "clear": MessageLookupByLibrary.simpleMessage("Limpiar"),
        "collectingBestQuotations": MessageLookupByLibrary.simpleMessage(
            "Estamos recopilando las mejores cotizaciones para tu solicitud. Esto puede tardar un poco."),
        "common_address": MessageLookupByLibrary.simpleMessage("Dirección"),
        "common_after": MessageLookupByLibrary.simpleMessage("Después"),
        "common_back": MessageLookupByLibrary.simpleMessage("Atrás"),
        "common_before": MessageLookupByLibrary.simpleMessage("Antes"),
        "common_block": MessageLookupByLibrary.simpleMessage("Bloque"),
        "common_building": MessageLookupByLibrary.simpleMessage("Edificio"),
        "common_call": MessageLookupByLibrary.simpleMessage("Llamar"),
        "common_cancel": MessageLookupByLibrary.simpleMessage("Cancelar"),
        "common_category": MessageLookupByLibrary.simpleMessage("Categoría"),
        "common_completed": MessageLookupByLibrary.simpleMessage("Completado"),
        "common_customer_name":
            MessageLookupByLibrary.simpleMessage("Nombre del cliente"),
        "common_dash": MessageLookupByLibrary.simpleMessage("-"),
        "common_dashboard": MessageLookupByLibrary.simpleMessage("Panel"),
        "common_email":
            MessageLookupByLibrary.simpleMessage("Correo electrónico"),
        "common_full_name":
            MessageLookupByLibrary.simpleMessage("Nombre completo"),
        "common_hash_prefix": MessageLookupByLibrary.simpleMessage("#"),
        "common_job_description":
            MessageLookupByLibrary.simpleMessage("Descripción del trabajo:"),
        "common_logout": MessageLookupByLibrary.simpleMessage("Cerrar sesión"),
        "common_mobile_number":
            MessageLookupByLibrary.simpleMessage("Número de móvil"),
        "common_na": MessageLookupByLibrary.simpleMessage("N/D"),
        "common_next": MessageLookupByLibrary.simpleMessage("Siguiente"),
        "common_no_file_selected":
            MessageLookupByLibrary.simpleMessage("Ningún archivo seleccionado"),
        "common_none": MessageLookupByLibrary.simpleMessage("Ninguno"),
        "common_not_added": MessageLookupByLibrary.simpleMessage("No añadido"),
        "common_notes": MessageLookupByLibrary.simpleMessage("Notas"),
        "common_password": MessageLookupByLibrary.simpleMessage("Contraseña"),
        "common_phone": MessageLookupByLibrary.simpleMessage("Teléfono"),
        "common_priority": MessageLookupByLibrary.simpleMessage("Prioridad"),
        "common_requested": MessageLookupByLibrary.simpleMessage("Solicitado"),
        "common_requested_date":
            MessageLookupByLibrary.simpleMessage("Fecha solicitada:"),
        "common_save": MessageLookupByLibrary.simpleMessage("Guardar"),
        "common_service_name":
            MessageLookupByLibrary.simpleMessage("Nombre del servicio"),
        "common_sign_in":
            MessageLookupByLibrary.simpleMessage("Iniciar sesión"),
        "common_sign_up": MessageLookupByLibrary.simpleMessage("Registrarse"),
        "common_status": MessageLookupByLibrary.simpleMessage("Estado"),
        "common_upload": MessageLookupByLibrary.simpleMessage("Subir"),
        "common_user_id": MessageLookupByLibrary.simpleMessage("ID de usuario"),
        "common_view_details":
            MessageLookupByLibrary.simpleMessage("Ver detalles"),
        "communityColon": MessageLookupByLibrary.simpleMessage("Comunidad:"),
        "compare": MessageLookupByLibrary.simpleMessage("Comparar"),
        "compareImages":
            MessageLookupByLibrary.simpleMessage("Comparar imágenes"),
        "confirmPassword":
            MessageLookupByLibrary.simpleMessage("Confirmar contraseña"),
        "connectingResidents": MessageLookupByLibrary.simpleMessage(
            "Conectando residentes, servicios y soporte—todo sin fricciones en una sola app."),
        "connecting_residents_alt":
            MessageLookupByLibrary.simpleMessage("Conectando residentes…"),
        "contactColon": MessageLookupByLibrary.simpleMessage("Contacto:"),
        "currency_aed": MessageLookupByLibrary.simpleMessage("AED"),
        "currentPassword":
            MessageLookupByLibrary.simpleMessage("Contraseña actual"),
        "customLocation":
            MessageLookupByLibrary.simpleMessage("Ubicación personalizada"),
        "dashboardSection": MessageLookupByLibrary.simpleMessage("Panel"),
        "dashboard_completed":
            MessageLookupByLibrary.simpleMessage("Completado"),
        "dashboard_ongoing": MessageLookupByLibrary.simpleMessage("En curso"),
        "daysAgo": m0,
        "deleteAccount":
            MessageLookupByLibrary.simpleMessage("Eliminar cuenta"),
        "deleteAccountConfirmText": m1,
        "deleteAccountIrreversible": MessageLookupByLibrary.simpleMessage(
            "Esta acción es irreversible y eliminará tu perfil, historial y preferencias de forma permanente."),
        "deleteAccountWarning": MessageLookupByLibrary.simpleMessage(
            "Estás a punto de eliminar tu cuenta y todos los datos asociados."),
        "description": MessageLookupByLibrary.simpleMessage("Descripción"),
        "dontHaveAccount":
            MessageLookupByLibrary.simpleMessage("No tienes una cuenta?"),
        "downloadInvoice":
            MessageLookupByLibrary.simpleMessage("Descargar factura"),
        "editProfile": MessageLookupByLibrary.simpleMessage("Editar perfil"),
        "editServices":
            MessageLookupByLibrary.simpleMessage("Editar servicios"),
        "emailAddress":
            MessageLookupByLibrary.simpleMessage("Dirección de correo"),
        "emailOrPhone": MessageLookupByLibrary.simpleMessage(
            "Correo electrónico o número de teléfono"),
        "emailRequired":
            MessageLookupByLibrary.simpleMessage("El correo es obligatorio"),
        "employeeNameColon":
            MessageLookupByLibrary.simpleMessage("Nombre del empleado:"),
        "employeeVerificationInProgress": MessageLookupByLibrary.simpleMessage(
            "El proceso de verificación del empleado está en curso. Una vez completado, el empleado visitará tu sitio para la inspección y cotización precisa."),
        "enquireNow": MessageLookupByLibrary.simpleMessage("Consultar ahora"),
        "estimatedArrivalLabel":
            MessageLookupByLibrary.simpleMessage("Llegada estimada:"),
        "estimatedServiceTimeBy": m2,
        "favorites": MessageLookupByLibrary.simpleMessage("Favoritos"),
        "feedback": MessageLookupByLibrary.simpleMessage("Comentario"),
        "feedbackPrompt": MessageLookupByLibrary.simpleMessage(
            "Valoramos tus comentarios—ayúdanos a mejorar compartiendo tu experiencia."),
        "filterServices":
            MessageLookupByLibrary.simpleMessage("Filtrar servicios"),
        "forgetPassword":
            MessageLookupByLibrary.simpleMessage("Olvidaste tu contraseña?"),
        "grand_total_label":
            MessageLookupByLibrary.simpleMessage("Total general"),
        "history_card_book_again":
            MessageLookupByLibrary.simpleMessage("Reservar de nuevo"),
        "history_card_view_details":
            MessageLookupByLibrary.simpleMessage("Ver detalles"),
        "holdNote": MessageLookupByLibrary.simpleMessage(
            "Nota: el trabajo está en espera por un problema pendiente."),
        "home": MessageLookupByLibrary.simpleMessage("Inicio"),
        "incorrectEmailFormat": MessageLookupByLibrary.simpleMessage(
            "Formato de correo incorrecto"),
        "initiatePayment": MessageLookupByLibrary.simpleMessage("Iniciar pago"),
        "invalidEmail": MessageLookupByLibrary.simpleMessage(
            "Correo electrónico no válido"),
        "invalidMobile":
            MessageLookupByLibrary.simpleMessage("Número de móvil no válido"),
        "jobDescriptionHint":
            MessageLookupByLibrary.simpleMessage("Descripción breve…"),
        "jobIdFormat": m3,
        "jobRequestList": MessageLookupByLibrary.simpleMessage(
            "Lista de solicitudes de trabajo"),
        "jobRequestSubmittedToVendors": MessageLookupByLibrary.simpleMessage(
            "Tu solicitud se ha enviado a los proveedores seleccionados."),
        "latShort": MessageLookupByLibrary.simpleMessage("Lat"),
        "lngShort": MessageLookupByLibrary.simpleMessage("Lng"),
        "login": MessageLookupByLibrary.simpleMessage("Iniciar sesión"),
        "loginSuccess":
            MessageLookupByLibrary.simpleMessage("¡Inicio de sesión correcto!"),
        "makePayment": MessageLookupByLibrary.simpleMessage("Realizar pago"),
        "messages": MessageLookupByLibrary.simpleMessage("Mensajes"),
        "mobileHintUAE": MessageLookupByLibrary.simpleMessage("5x xxx xxxx"),
        "mobileRequired": MessageLookupByLibrary.simpleMessage(
            "El número de móvil es obligatorio"),
        "monitorProgressFromSection": m4,
        "nav_explore": MessageLookupByLibrary.simpleMessage("Explorar"),
        "nav_jobs": MessageLookupByLibrary.simpleMessage("Trabajos"),
        "nav_quotation": MessageLookupByLibrary.simpleMessage("Cotización"),
        "near10km": MessageLookupByLibrary.simpleMessage("A 10 km"),
        "near1km": MessageLookupByLibrary.simpleMessage("A 1 km"),
        "near5km": MessageLookupByLibrary.simpleMessage("A 5 km"),
        "networkErrorTitle":
            MessageLookupByLibrary.simpleMessage("Error de red"),
        "newPassword": MessageLookupByLibrary.simpleMessage("Nueva contraseña"),
        "newService": MessageLookupByLibrary.simpleMessage("Nuevo servicio"),
        "noImagePairsAvailable": MessageLookupByLibrary.simpleMessage(
            "No hay pares de imágenes disponibles"),
        "noInternetMessage": MessageLookupByLibrary.simpleMessage(
            "Sin conexión a Internet.\nPor favor, verifica tu conexión e inténtalo de nuevo."),
        "noJobsFound":
            MessageLookupByLibrary.simpleMessage("No se encontraron trabajos"),
        "noOngoingJobs":
            MessageLookupByLibrary.simpleMessage("No hay trabajos en curso."),
        "noPreviousJobs":
            MessageLookupByLibrary.simpleMessage("Sin trabajos previos"),
        "noQuotationsFound": MessageLookupByLibrary.simpleMessage(
            "No se encontraron cotizaciones"),
        "noRequestsFound": MessageLookupByLibrary.simpleMessage(
            "No se encontraron solicitudes"),
        "notes_title": MessageLookupByLibrary.simpleMessage("Notas:"),
        "notifications": MessageLookupByLibrary.simpleMessage("Notificaciones"),
        "otpSentMessage": MessageLookupByLibrary.simpleMessage(
            "Hemos enviado un código de 6 dígitos a tu correo registrado."),
        "owner": MessageLookupByLibrary.simpleMessage("Propietario"),
        "pageNotFound":
            MessageLookupByLibrary.simpleMessage("Página no encontrada"),
        "pageNotFoundDescription": MessageLookupByLibrary.simpleMessage(
            "404 - La página que buscas no existe."),
        "passwordRequired": MessageLookupByLibrary.simpleMessage(
            "La contraseña es obligatoria"),
        "passwordTooShort": MessageLookupByLibrary.simpleMessage(
            "La contraseña debe tener al menos 6 caracteres"),
        "paymentMethodColon":
            MessageLookupByLibrary.simpleMessage("Método de pago:"),
        "paymentSuccessful":
            MessageLookupByLibrary.simpleMessage("Pago exitoso"),
        "payment_apply": MessageLookupByLibrary.simpleMessage("Aplicar"),
        "payment_card_details":
            MessageLookupByLibrary.simpleMessage("Datos de la tarjeta"),
        "payment_card_number":
            MessageLookupByLibrary.simpleMessage("Número de tarjeta"),
        "payment_cardholder_name":
            MessageLookupByLibrary.simpleMessage("Nombre del titular"),
        "payment_contact_info":
            MessageLookupByLibrary.simpleMessage("Información de contacto"),
        "payment_cvv": MessageLookupByLibrary.simpleMessage("CVV"),
        "payment_email_address":
            MessageLookupByLibrary.simpleMessage("Dirección de correo"),
        "payment_expiry_date":
            MessageLookupByLibrary.simpleMessage("Fecha de caducidad"),
        "payment_job_id_format": m5,
        "payment_line_qty_suffix": m6,
        "payment_method":
            MessageLookupByLibrary.simpleMessage("Método de pago"),
        "payment_pay_cta": m7,
        "payment_phone_number":
            MessageLookupByLibrary.simpleMessage("Número de teléfono"),
        "payment_price_breakdown":
            MessageLookupByLibrary.simpleMessage("Desglose de precios"),
        "payment_promo_code":
            MessageLookupByLibrary.simpleMessage("Código promocional"),
        "payment_service_details":
            MessageLookupByLibrary.simpleMessage("Detalles del servicio"),
        "payment_show_less":
            MessageLookupByLibrary.simpleMessage("Mostrar menos"),
        "payment_show_more":
            MessageLookupByLibrary.simpleMessage("Mostrar más"),
        "payment_subtotal": MessageLookupByLibrary.simpleMessage("Subtotal"),
        "payment_terms_1": MessageLookupByLibrary.simpleMessage(
            "Al continuar, autorizas el cargo del importe mostrado al método de pago seleccionado."),
        "payment_terms_2": MessageLookupByLibrary.simpleMessage(
            "Todos los pagos son definitivos y no reembolsables salvo obligación legal aplicable."),
        "payment_terms_3": MessageLookupByLibrary.simpleMessage(
            "La prestación del servicio está sujeta a disponibilidad y programación."),
        "payment_terms_4": MessageLookupByLibrary.simpleMessage(
            "No somos responsables de retrasos o interrupciones por causas fuera de nuestro control (p. ej., problemas técnicos o de terceros)."),
        "payment_terms_5": MessageLookupByLibrary.simpleMessage(
            "Tus datos de contacto se usarán solo para comunicaciones transaccionales y actualizaciones del servicio."),
        "payment_terms_6": MessageLookupByLibrary.simpleMessage(
            "Al completar el pago, reconoces haber leído y aceptado estos Términos y Condiciones."),
        "payment_total": MessageLookupByLibrary.simpleMessage("TOTAL"),
        "payment_vat": MessageLookupByLibrary.simpleMessage("IVA"),
        "pendingQuotation":
            MessageLookupByLibrary.simpleMessage("Cotización pendiente"),
        "pleaseChooseYourRole":
            MessageLookupByLibrary.simpleMessage("Elige tu rol para continuar"),
        "pleaseEnterVerificationCode": MessageLookupByLibrary.simpleMessage(
            "Introduce tu código de verificación"),
        "preferredDateTime":
            MessageLookupByLibrary.simpleMessage("Fecha y hora preferidas"),
        "priceRangeWithAed": m8,
        "price_grand_total":
            MessageLookupByLibrary.simpleMessage("Total general"),
        "price_subtotal": MessageLookupByLibrary.simpleMessage("Subtotal"),
        "price_vat_with_rate": MessageLookupByLibrary.simpleMessage("IVA (5%)"),
        "privacyPolicy":
            MessageLookupByLibrary.simpleMessage("Política de privacidad"),
        "profile": MessageLookupByLibrary.simpleMessage("Perfil"),
        "quotationDeclined":
            MessageLookupByLibrary.simpleMessage("Cotización rechazada"),
        "quotationId": m9,
        "quotationItems":
            MessageLookupByLibrary.simpleMessage("Elementos de la cotización"),
        "quotationList":
            MessageLookupByLibrary.simpleMessage("Lista de cotizaciones"),
        "quotationNotProvidedYet": MessageLookupByLibrary.simpleMessage(
            "Aún no se ha proporcionado la cotización"),
        "quotation_add_material_row":
            MessageLookupByLibrary.simpleMessage("Agregar fila de material"),
        "quotation_add_service_row":
            MessageLookupByLibrary.simpleMessage("Agregar fila de servicio"),
        "quotation_breakdown_title":
            MessageLookupByLibrary.simpleMessage("Desglose de la cotización"),
        "quotation_card_amount_label":
            MessageLookupByLibrary.simpleMessage("AED"),
        "quotation_card_status_approved":
            MessageLookupByLibrary.simpleMessage("Aprobada"),
        "quotation_card_status_pending":
            MessageLookupByLibrary.simpleMessage("Pendiente"),
        "quotation_card_status_rejected":
            MessageLookupByLibrary.simpleMessage("Rechazada"),
        "quotation_details_title":
            MessageLookupByLibrary.simpleMessage("Detalles de la cotización"),
        "quotation_material_title":
            MessageLookupByLibrary.simpleMessage("Detalles del material"),
        "quotation_notes_hint": MessageLookupByLibrary.simpleMessage(
            "Añade notas adicionales aquí"),
        "quotation_notes_label": MessageLookupByLibrary.simpleMessage("Notas"),
        "quotation_service_title":
            MessageLookupByLibrary.simpleMessage("Detalles del servicio"),
        "quotation_table_charges":
            MessageLookupByLibrary.simpleMessage("Cargos"),
        "quotation_table_description":
            MessageLookupByLibrary.simpleMessage("Descripción"),
        "quotation_table_qty": MessageLookupByLibrary.simpleMessage("Cant."),
        "quotation_table_total": MessageLookupByLibrary.simpleMessage("Total"),
        "quotation_table_unit_price":
            MessageLookupByLibrary.simpleMessage("Precio unitario"),
        "ratingExcellent": MessageLookupByLibrary.simpleMessage("Excelente"),
        "ratingGood": MessageLookupByLibrary.simpleMessage("Bueno"),
        "ratingNeutral": MessageLookupByLibrary.simpleMessage("Neutral"),
        "ratingPoor": MessageLookupByLibrary.simpleMessage("Malo"),
        "ratingVeryBad": MessageLookupByLibrary.simpleMessage("Muy malo"),
        "ratingsAndReviews":
            MessageLookupByLibrary.simpleMessage("Calificaciones y reseñas"),
        "ratingsAndReviewsCount": m10,
        "rebookService":
            MessageLookupByLibrary.simpleMessage("Volver a reservar"),
        "registration_address_title":
            MessageLookupByLibrary.simpleMessage("Detalles de la dirección"),
        "registration_create_account_subtitle":
            MessageLookupByLibrary.simpleMessage(
                "Una sola cuenta, posibilidades infinitas."),
        "registration_create_account_title":
            MessageLookupByLibrary.simpleMessage("Crea tu cuenta"),
        "registration_hint_community":
            MessageLookupByLibrary.simpleMessage("Introduce la comunidad"),
        "registration_privacy_text": MessageLookupByLibrary.simpleMessage(
            "Al crear esta cuenta aceptas los Términos y Condiciones y nuestra Política de Privacidad"),
        "remarksColon": MessageLookupByLibrary.simpleMessage("Observaciones:"),
        "rememberMe": MessageLookupByLibrary.simpleMessage("Acuérdate de mí"),
        "requestIdColon":
            MessageLookupByLibrary.simpleMessage("ID de solicitud:"),
        "requestSentSuccessfully": MessageLookupByLibrary.simpleMessage(
            "Solicitud enviada correctamente"),
        "requestedDate": m11,
        "requiredField":
            MessageLookupByLibrary.simpleMessage("Este campo es obligatorio"),
        "resendAvailableIn": m12,
        "resendCode": MessageLookupByLibrary.simpleMessage("Reenviar código"),
        "resetPassword":
            MessageLookupByLibrary.simpleMessage("Restablecer contraseña"),
        "resetPasswordDescription": MessageLookupByLibrary.simpleMessage(
            "Introduce y confirma tu nueva contraseña para completar el proceso."),
        "retry": MessageLookupByLibrary.simpleMessage("Reintentar"),
        "reviewsCount": m13,
        "reviewsCountParen": m14,
        "rework": MessageLookupByLibrary.simpleMessage("Retrabajo"),
        "savePassword":
            MessageLookupByLibrary.simpleMessage("Guardar contraseña"),
        "search": MessageLookupByLibrary.simpleMessage("Buscar"),
        "searchYourAddress":
            MessageLookupByLibrary.simpleMessage("Busca tu dirección"),
        "select": MessageLookupByLibrary.simpleMessage("Seleccionar"),
        "selectCategory":
            MessageLookupByLibrary.simpleMessage("Seleccionar categoría"),
        "selectLocation":
            MessageLookupByLibrary.simpleMessage("Seleccionar ubicación"),
        "selectServiceType": MessageLookupByLibrary.simpleMessage(
            "Seleccionar tipo de servicio"),
        "selectSpecificService": MessageLookupByLibrary.simpleMessage(
            "Seleccionar servicio específico"),
        "selectThisLocation":
            MessageLookupByLibrary.simpleMessage("Seleccionar esta ubicación"),
        "sent_quotations_empty": MessageLookupByLibrary.simpleMessage(
            "No hay cotizaciones enviadas."),
        "services": MessageLookupByLibrary.simpleMessage("Servicios"),
        "settings": MessageLookupByLibrary.simpleMessage("Ajustes"),
        "showLess": MessageLookupByLibrary.simpleMessage("Ver menos"),
        "showMore": MessageLookupByLibrary.simpleMessage("Ver más"),
        "signInWithUaePass":
            MessageLookupByLibrary.simpleMessage("Iniciar sesión con UAE PASS"),
        "siteVisitRequestedByVendor": MessageLookupByLibrary.simpleMessage(
            "Visita al sitio solicitada por el proveedor"),
        "siteVisitRequired":
            MessageLookupByLibrary.simpleMessage("Se requiere visita al sitio"),
        "siteVisitStatus": MessageLookupByLibrary.simpleMessage(
            "Estado de la visita al sitio"),
        "site_visit_add_employee":
            MessageLookupByLibrary.simpleMessage("Agregar empleado"),
        "site_visit_assign_employee":
            MessageLookupByLibrary.simpleMessage("Asignar empleado"),
        "site_visit_assigned_employees":
            MessageLookupByLibrary.simpleMessage("Empleados asignados"),
        "site_visit_back_home":
            MessageLookupByLibrary.simpleMessage("Volver al inicio"),
        "site_visit_badge_accepted":
            MessageLookupByLibrary.simpleMessage("Visita al sitio aceptada"),
        "site_visit_badge_rejected":
            MessageLookupByLibrary.simpleMessage("Visita al sitio rechazada"),
        "site_visit_badge_requested":
            MessageLookupByLibrary.simpleMessage("Visita al sitio solicitada"),
        "site_visit_decline": MessageLookupByLibrary.simpleMessage("Rechazar"),
        "site_visit_empty": MessageLookupByLibrary.simpleMessage(
            "No hay solicitudes de visita al sitio"),
        "site_visit_no_employees": MessageLookupByLibrary.simpleMessage(
            "Aún no se han añadido empleados."),
        "site_visit_quotation_submitted": MessageLookupByLibrary.simpleMessage(
            "La cotización ha sido enviada."),
        "site_visit_submit_employees":
            MessageLookupByLibrary.simpleMessage("Enviar empleados"),
        "site_visit_update_quotation":
            MessageLookupByLibrary.simpleMessage("Actualizar cotización"),
        "sortBy": MessageLookupByLibrary.simpleMessage("Ordenar por"),
        "stepCategory": MessageLookupByLibrary.simpleMessage("Categoría"),
        "stepDetails": MessageLookupByLibrary.simpleMessage("Detalles"),
        "stepServiceType":
            MessageLookupByLibrary.simpleMessage("Tipo de servicio"),
        "submit": MessageLookupByLibrary.simpleMessage("Enviar"),
        "submit_quotation_button":
            MessageLookupByLibrary.simpleMessage("Enviar cotización"),
        "subtotal_label": MessageLookupByLibrary.simpleMessage("Subtotal"),
        "switchLng": MessageLookupByLibrary.simpleMessage("English"),
        "tenant": MessageLookupByLibrary.simpleMessage("Inquilino"),
        "thankYouForBooking":
            MessageLookupByLibrary.simpleMessage("¡Gracias por tu reserva!"),
        "thankYouForUsingService": MessageLookupByLibrary.simpleMessage(
            "¡Gracias por usar nuestro servicio!"),
        "top_vendors_default_address":
            MessageLookupByLibrary.simpleMessage("Dirección"),
        "top_vendors_default_vendor_name":
            MessageLookupByLibrary.simpleMessage("Nombre del proveedor"),
        "top_vendors_distance_unavailable":
            MessageLookupByLibrary.simpleMessage("Distancia no disponible"),
        "top_vendors_no_data": MessageLookupByLibrary.simpleMessage(
            "No se encontraron proveedores para este servicio"),
        "top_vendors_proceed":
            MessageLookupByLibrary.simpleMessage("Continuar"),
        "top_vendors_selected_count": m15,
        "top_vendors_subheading": MessageLookupByLibrary.simpleMessage(
            "Selecciona proveedores para obtener la mejor cotización del servicio"),
        "top_vendors_title":
            MessageLookupByLibrary.simpleMessage("Mejores proveedores"),
        "totalAmountColon":
            MessageLookupByLibrary.simpleMessage("Importe total:"),
        "totalInclVat":
            MessageLookupByLibrary.simpleMessage("Total (incl. IVA)"),
        "trackRequest":
            MessageLookupByLibrary.simpleMessage("Rastrear solicitud"),
        "tracking_close_map":
            MessageLookupByLibrary.simpleMessage("Cerrar mapa"),
        "tracking_est_distance":
            MessageLookupByLibrary.simpleMessage("Distancia estimada:"),
        "tracking_est_duration":
            MessageLookupByLibrary.simpleMessage("Duración estimada:"),
        "tracking_footer_call_with_name": m16,
        "tracking_footer_cancel":
            MessageLookupByLibrary.simpleMessage("Cancelar trabajo"),
        "tracking_loading": MessageLookupByLibrary.simpleMessage("Cargando..."),
        "unknownPlace":
            MessageLookupByLibrary.simpleMessage("Lugar desconocido"),
        "vat5": MessageLookupByLibrary.simpleMessage("IVA 5%"),
        "vat_label": MessageLookupByLibrary.simpleMessage("IVA (5%)"),
        "vendor": MessageLookupByLibrary.simpleMessage("Proveedor"),
        "vendorCannotEvaluateRemotely": MessageLookupByLibrary.simpleMessage(
            "El proveedor no puede evaluar el problema de forma remota. Se requiere visita e inspección para una cotización precisa."),
        "vendorRejectedYourRequest": MessageLookupByLibrary.simpleMessage(
            "El proveedor rechazó tu solicitud"),
        "vendor_appbar_title": MessageLookupByLibrary.simpleMessage("Panel"),
        "vendor_bank_account_number":
            MessageLookupByLibrary.simpleMessage("Número de cuenta"),
        "vendor_bank_already_account":
            MessageLookupByLibrary.simpleMessage("¿Ya tienes una cuenta? "),
        "vendor_bank_branch": MessageLookupByLibrary.simpleMessage("Sucursal"),
        "vendor_bank_cta_signup":
            MessageLookupByLibrary.simpleMessage("Registrarse"),
        "vendor_bank_iban": MessageLookupByLibrary.simpleMessage("Número IBAN"),
        "vendor_bank_name":
            MessageLookupByLibrary.simpleMessage("Nombre del banco"),
        "vendor_bank_privacy_consent": MessageLookupByLibrary.simpleMessage(
            "Al crear esta cuenta aceptas los Términos y Condiciones y nuestra Política de Privacidad"),
        "vendor_bank_sign_in":
            MessageLookupByLibrary.simpleMessage("Iniciar sesión"),
        "vendor_bank_swift_bic":
            MessageLookupByLibrary.simpleMessage("Código Swift / BIC"),
        "vendor_bank_title":
            MessageLookupByLibrary.simpleMessage("Datos bancarios"),
        "vendor_dashboard_action_assign_employee":
            MessageLookupByLibrary.simpleMessage("Asignar empleado"),
        "vendor_dashboard_action_manage_quotation":
            MessageLookupByLibrary.simpleMessage("Gestionar cotización"),
        "vendor_dashboard_action_service_history":
            MessageLookupByLibrary.simpleMessage("Historial de servicios"),
        "vendor_dashboard_action_view_new_request":
            MessageLookupByLibrary.simpleMessage("Ver nuevas solicitudes"),
        "vendor_dashboard_expiry_date":
            MessageLookupByLibrary.simpleMessage("Fecha de caducidad"),
        "vendor_dashboard_license_id":
            MessageLookupByLibrary.simpleMessage("ID de licencia"),
        "vendor_dashboard_pie_accepted":
            MessageLookupByLibrary.simpleMessage("Aceptados"),
        "vendor_dashboard_pie_label_jobs":
            MessageLookupByLibrary.simpleMessage("Trabajos"),
        "vendor_dashboard_pie_rejected":
            MessageLookupByLibrary.simpleMessage("Rechazados"),
        "vendor_dashboard_quick_actions":
            MessageLookupByLibrary.simpleMessage("Acciones rápidas"),
        "vendor_dashboard_quick_stats":
            MessageLookupByLibrary.simpleMessage("Estadísticas rápidas"),
        "vendor_dashboard_status":
            MessageLookupByLibrary.simpleMessage("Estado"),
        "vendor_dashboard_status_active":
            MessageLookupByLibrary.simpleMessage("Activa"),
        "vendor_dashboard_status_inactive":
            MessageLookupByLibrary.simpleMessage("Inactiva"),
        "vendor_dashboard_trade_license_status":
            MessageLookupByLibrary.simpleMessage(
                "Estado de la licencia comercial"),
        "vendor_drawer_title": MessageLookupByLibrary.simpleMessage("Menú"),
        "vendor_job_history_detail_before_after":
            MessageLookupByLibrary.simpleMessage("Fotos del antes y después"),
        "vendor_job_history_detail_title": MessageLookupByLibrary.simpleMessage(
            "Detalle del historial de trabajos"),
        "vendor_job_history_detail_total_amount":
            MessageLookupByLibrary.simpleMessage("Importe total"),
        "vendor_job_history_empty":
            MessageLookupByLibrary.simpleMessage("Sin historial de trabajos."),
        "vendor_onboard_back": MessageLookupByLibrary.simpleMessage("Atrás"),
        "vendor_onboard_description_label":
            MessageLookupByLibrary.simpleMessage("Descripción"),
        "vendor_onboard_logo_title":
            MessageLookupByLibrary.simpleMessage("Sube el logo de la empresa"),
        "vendor_onboard_submit": MessageLookupByLibrary.simpleMessage("Enviar"),
        "vendor_onboard_title":
            MessageLookupByLibrary.simpleMessage("¡Bienvenido a bordo!"),
        "vendor_onboard_upload_image_placeholder":
            MessageLookupByLibrary.simpleMessage(
                "Subir imagen\\nRecomendado: 500×500 px, PNG/JPG"),
        "vendor_trade_license_expiry_label":
            MessageLookupByLibrary.simpleMessage(
                "Fecha de caducidad de la licencia"),
        "vendor_trade_license_number_label":
            MessageLookupByLibrary.simpleMessage(
                "Número de licencia comercial"),
        "vendor_trading_title":
            MessageLookupByLibrary.simpleMessage("Detalles comerciales"),
        "vendorsWillNotify": MessageLookupByLibrary.simpleMessage(
            "Se te notificará en cuanto los proveedores respondan."),
        "verify": MessageLookupByLibrary.simpleMessage("Verificar"),
        "verifyProgress":
            MessageLookupByLibrary.simpleMessage("Verificar progreso"),
        "viewAll": MessageLookupByLibrary.simpleMessage("Ver todo"),
        "waitingForVendorResponseRejectedSiteVisit":
            MessageLookupByLibrary.simpleMessage(
                "Esperando respuesta del proveedor. Has rechazado la visita al sitio."),
        "welcome": MessageLookupByLibrary.simpleMessage("Bienvenido a la app"),
        "welcomeToCommunityApp": MessageLookupByLibrary.simpleMessage(
            "Bienvenido a HandyMan Solutions"),
        "welcome_to_community_app":
            MessageLookupByLibrary.simpleMessage("Bienvenido a Community App"),
        "workDetails":
            MessageLookupByLibrary.simpleMessage("Detalles del trabajo"),
        "youWillReceiveEmailAt":
            MessageLookupByLibrary.simpleMessage("Recibirás un correo en"),
        "yourRoleHelpsUs": MessageLookupByLibrary.simpleMessage(
            "Tu rol nos ayuda a ofrecerte la experiencia adecuada.")
      };
}
