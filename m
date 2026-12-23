Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.98.172.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039275;
	b=rc+WvTPNy1eSd8aYwMYTCa6EI9ljR7hkSoR5gaP5lCwCBKhvsnRoHr0x98bQkNgrDSQs
	 kjkC/e4BmCd5GmPnT1dcu48rGKvZ4H9ei6EZttV3FrbkDz3JpXlGUnHNguZsuSMm2zsAD
	 eFkk/wQzq6JvtSlaMAt9DcoEEwwyPte8xDV9M/ZdDj/ejJQE02pyTGURJghsxBZX4XeAs
	 zWW4dwNL/Ic93XuEMn2cGzGWyMRmevForMFvraWC78V/iT/NSBxcaZ04c9thzh3rfg07a
	 wauMu4ej0OX9gJJVDGzb1ulGnAsq/FOrCrVdE6l2e1Ks2B8AUiGY3iMcvVK34XpVoCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039275;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=vAiItBFQ2Qrh3drM4QjdCZf44BAca8U6xY5aXlOe0fs=;
	b=PHfJv68mbAv6Cu+00j2HLEWShyUSsJw5IGgIcI3jruAU+72IHGZ9RhMigsao3ObQ7yMA
	 6BgjasKdkH6V8+crJk7u0z+BDBL81lsfdAR6MQNcYoih9oKl+h5AMiWyMQ5Sney5ToJUk
	 4j2GHce8hMw/x8OwAY7JJhW4VljYVNeWeNE7kJWIa8yCrVxnvzQ0mmd1cYzCPN8YQPj8A
	 yjgO1QTFAdHFO913oMuYo6rY4n7H5yehrZJK19OkUKIp9hNTo9yQKZeKwOUx+Wid0HfG5
	 gZItT4D4iGz/5OzFSuWnX7LOxklcBmRDa7fZWDihXYhuoWFgM7IFvdRERwhMTDT38IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=larochette.me;
	spf=pass smtp.mailfrom=larochette.me;
	dkim=pass header.d=larochette.me header.i=@larochette.me header.a=rsa-sha256 header.s=ovhmo4160331-selector1 header.b=s95mLYq0;
	arc=none smtp.remote-ip=87.98.172.75
Received: from 4.mo560.mail-out.ovh.net (4.mo560.mail-out.ovh.net [87.98.172.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FE8606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 15:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57FE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=larochette.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=larochette.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=larochette.me header.i=@larochette.me header.a=rsa-sha256 header.s=ovhmo4160331-selector1 header.b=s95mLYq0
Received: from director7.ghost.mail-out.ovh.net (unknown [10.110.54.112])
	by mo560.mail-out.ovh.net (Postfix) with ESMTP id 4jvbL86vBGzBCJK
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 15:21:04 +0000 (UTC)
Received: from ghost-submission-7d56dd4568-hh5vx (unknown [10.110.113.149])
	by director7.ghost.mail-out.ovh.net (Postfix) with ESMTPS id A152BC051F;
	Wed, 23 Dec 2026 15:21:04 +0000 (UTC)
Received: from larochette.me ([37.59.142.108])
	by ghost-submission-7d56dd4568-hh5vx with ESMTPSA
	id VJ/QGuDmK2t/8A8Ag5Ve2w
	(envelope-from <david@larochette.me>); Wed, 23 Dec 2026 15:21:04 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-108S002473fa115-98ce-42ec-94ce-88a825fd8cab,
                    02A18AEA5B305A3027BE2C3C9C160D5E26A33855) smtp.auth=david@larochette.me
X-OVh-ClientIp:77.130.96.129
From: David LAROCHETTE <david@larochette.me>
To: linux-bluetooth@vger.kernel.org
Cc: david@larochette.me
Subject: [PATCH BlueZ] obexd: Add ErrorCode and ErrorMessage to Transfer1
Date: Wed, 23 Dec 2026 16:20:40 +0100
Message-ID: <20261223152040.2451485-1-david@larochette.me>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 16636297026286873708
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTE1hhcxRS9H+S09GeQrFdRdk1M1OhT3erFWSxvECzmY81RqZZOTfWbNhRoLGY+0EN+xtfq/HMioAlREVtI22iLgMq16lQSLBr4PvGhcKBb6S8QSqJsDTpaXC8U6cM/vYkXBc/Hcqq49zSDqgOD4zCoPGlU14Y9SaCqy2oSGg7bDPyG/c0yeQOEft41OXANU9rdrz0IdsQ7xL50/741ziw56loeU7pcb8eCOiNPRhBtFoUJTvS9RwKdh6UfNW02eCmkyi4kCsimNtgKiSndxP8ucDvpBKvjlIfJfz694eB93vaMclXiFQkkhqrU+9dYiUVMk5u5wfmgijSYCShpQHb3IpMzG3llFr2CziCzkK4UaDG+sgEh09YPoWXDe+k+QSqu0Soe6v6mmeqQUMcEN1kERxxQB/g/r8kMbfYqH92lokkW62PO1ZhDMSgVx92BtGl1DbpXBPsimCpacJdNH640/oHnGtNYkizsQ7mDTQp2bPZ9QwToeFKOScx9NH1UClfxPBstWw7Fkm/rxeZmqPVcVGdCkfq8l2kx2/xrUoBJs6qKgtMzWokmIozQkb/BoRIE3huUZ/plZMxJitgygT4muVI4RCwgVm2S+cm1YBgfh409FsgX8NKIkrL4kqKogw19ofPS+T1vmw+yc6w9mPu5s7wjXxw7nWiOcIT9SnfP2JA
DKIM-Signature: a=rsa-sha256; bh=vAiItBFQ2Qrh3drM4QjdCZf44BAca8U6xY5aXlOe0fs=;
 c=relaxed/relaxed; d=larochette.me; h=From; s=ovhmo4160331-selector1;
 t=1798039265; v=1;
 b=s95mLYq0XpLtIZ1j3x057gGNGz1hhbV8+Ncp0ahHC055c8b/gMHfNT16hKdyrykTUE91HTj5
 GZ/cF3SdeqTboeBm/DWlHdEFr77QVJdaY2zjKBGBBy8Ulqvs8Hv5P781y+tia+ciYsQ71C74JpA
 4KJfgcu3bty+8G5g6uu9vc37lJNEKdiEaukwiagxiMUK9C3JbHFtqzxqEZB1feAAg0ULz3c9aaI
 0CZ6hXp7i7MQO96qQajTG80ZRTd+8gNiqapJMC7p6Tk2pWgFI+D/AiS8sYyy68i5dfrGko5RJb6
 sgw7Wmv8vEu+MAhfnB/UhNEhv90E24fLuOiIyDWyPRZYw==

When a transfer fails, org.bluez.obex.Transfer1 only goes to Status "error":
the reason (for example the OBEX response "Unsupported Media Type" of a
phone that refuses the file type) is only written to the obexd log, so a
client cannot tell the user why the transfer failed.

Keep the error of xfer_complete() and expose it as two optional read-only
properties: ErrorMessage (text) and ErrorCode (OBEX response code, only when
the remote device answered with an error response). They are set before
Status changes, so a client that sees "error" can read them.

Co-Authored-By: Claude <noreply@anthropic.com>
Signed-off-by: David LAROCHETTE <david@larochette.me>
---
Context (not part of the commit message):

I am working on KDE Bluedevil's bluedevil-sendfile, which sends files through
org.bluez.obex.ObjectPush1. An Android phone refuses a file named *.kdbx with
"Unsupported Media Type" (it accepts the same bytes named *.txt), and the user
is told nothing. The silent failure itself is a Bluedevil bug (KDE bug 530814,
fixed in KDE MR !294). Once Bluedevil reports the failure, it can only say that
it failed: the only trace of the reason is the obexd log, since Transfer1 exposes
Status "error" and nothing else.

This patch exposes the error that xfer_complete() already has, so that a client
can show it. ErrorMessage is always set on failure; ErrorCode only when the
remote device answered with an OBEX error response. Both are set before Status
changes, so they can be read on the same PropertiesChanged signal.

Tested with obexd 5.88 on Fedora and a real phone: the refused transfer reports
ErrorMessage "Unsupported Media Type" and ErrorCode 79 (0x4f); an accepted
transfer has neither property. Applies cleanly to current master. I am open to
other names or to a different shape if you prefer.

This patch was prepared with AI assistance (Claude); I reviewed it and tested it
on real hardware.

 doc/org.bluez.obex.Transfer.rst | 16 ++++++++
 obexd/client/transfer.c         | 65 ++++++++++++++++++++++++++++++++-
 2 files changed, 79 insertions(+), 2 deletions(-)

diff --git a/doc/org.bluez.obex.Transfer.rst b/doc/org.bluez.obex.Transfer.rst
index f053def..5152843 100644
--- a/doc/org.bluez.obex.Transfer.rst
+++ b/doc/org.bluez.obex.Transfer.rst
@@ -77,6 +77,22 @@ object Session [readonly]
 
 The object path of the session the transfer belongs to.
 
+byte ErrorCode [readonly, optional]
+```````````````````````````````````
+
+OBEX response code (without the final bit) with which the remote device
+refused the transfer, for example 0x4f for "Unsupported Media Type".
+
+Only present when **Status** is **"error"** and the failure is an error
+response of the remote device (not a cancellation, a timeout or a disconnection).
+
+string ErrorMessage [readonly, optional]
+````````````````````````````````````````
+
+Human readable reason of the failure, as logged by obexd.
+
+Only present when **Status** is **"error"**. It is set before **Status** changes.
+
 string Name [readonly, optional]
 ````````````````````````````````
 
diff --git a/obexd/client/transfer.c b/obexd/client/transfer.c
index d8ecb60..2a8a40d 100644
--- a/obexd/client/transfer.c
+++ b/obexd/client/transfer.c
@@ -75,6 +75,9 @@ struct obc_transfer {
 	gint64 transferred;
 	gint64 progress;
 	guint progress_id;
+	gboolean has_error_code;
+	uint8_t error_code;	/* OBEX response code, if the remote refused */
+	char *error_message;
 };
 
 static GQuark obc_transfer_error_quark(void)
@@ -383,6 +386,44 @@ static gboolean get_session(const GDBusPropertyTable *property,
 	return TRUE;
 }
 
+static gboolean error_code_exists(const GDBusPropertyTable *property,
+								void *data)
+{
+	struct obc_transfer *transfer = data;
+
+	return transfer->has_error_code;
+}
+
+static gboolean get_error_code(const GDBusPropertyTable *property,
+					DBusMessageIter *iter, void *data)
+{
+	struct obc_transfer *transfer = data;
+
+	dbus_message_iter_append_basic(iter, DBUS_TYPE_BYTE,
+						&transfer->error_code);
+
+	return TRUE;
+}
+
+static gboolean error_message_exists(const GDBusPropertyTable *property,
+								void *data)
+{
+	struct obc_transfer *transfer = data;
+
+	return transfer->error_message != NULL;
+}
+
+static gboolean get_error_message(const GDBusPropertyTable *property,
+					DBusMessageIter *iter, void *data)
+{
+	struct obc_transfer *transfer = data;
+
+	dbus_message_iter_append_basic(iter, DBUS_TYPE_STRING,
+						&transfer->error_message);
+
+	return TRUE;
+}
+
 static const GDBusMethodTable obc_transfer_methods[] = {
 	{ GDBUS_METHOD("Suspend", NULL, NULL, obc_transfer_suspend) },
 	{ GDBUS_METHOD("Resume", NULL, NULL, obc_transfer_resume) },
@@ -398,6 +439,8 @@ static const GDBusPropertyTable obc_transfer_properties[] = {
 	{ "Filename", "s", get_filename, NULL, filename_exists },
 	{ "Transferred", "t", get_transferred, NULL, transferred_exists },
 	{ "Session", "o", get_session },
+	{ "ErrorCode", "y", get_error_code, NULL, error_code_exists },
+	{ "ErrorMessage", "s", get_error_message, NULL, error_message_exists },
 	{ }
 };
 
@@ -454,6 +497,7 @@ static void obc_transfer_free(struct obc_transfer *transfer)
 	g_free(transfer->filename);
 	g_free(transfer->name);
 	g_free(transfer->type);
+	g_free(transfer->error_message);
 	g_free(transfer->session);
 	g_free(transfer->path);
 	g_free(transfer);
@@ -672,10 +716,27 @@ static void xfer_complete(GObex *obex, GError *err, gpointer user_data)
 	if (transfer->status == TRANSFER_STATUS_SUSPENDED)
 		g_obex_resume(transfer->obex);
 
-	if (err)
+	if (err) {
+		/* Publish the reason before the status, so that a client
+		 * that sees "error" can read it at once. */
+		g_free(transfer->error_message);
+		transfer->error_message = g_strdup(err->message);
+		g_dbus_emit_property_changed(transfer->conn, transfer->path,
+					TRANSFER_INTERFACE, "ErrorMessage");
+
+		transfer->has_error_code = err->domain == G_OBEX_ERROR &&
+						G_OBEX_PROTO_ERROR(err->code);
+		if (transfer->has_error_code) {
+			transfer->error_code = err->code;
+			g_dbus_emit_property_changed(transfer->conn,
+					transfer->path, TRANSFER_INTERFACE,
+					"ErrorCode");
+		}
+
 		transfer_set_status(transfer, TRANSFER_STATUS_ERROR);
-	else
+	} else {
 		transfer_set_status(transfer, TRANSFER_STATUS_COMPLETE);
+	}
 
 	if (callback == NULL)
 		return;
-- 
2.56.1

