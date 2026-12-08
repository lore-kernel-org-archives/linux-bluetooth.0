Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738282;
	b=lMJrLHg8GqTq8OdLCFKxhBCmUeXD4dTS6VHrGRkt2mi5Hme5nP2hBgetMCVkZ/uxLGXh
	 1I4AsbsBG/XpKsMnvzFh5HGjeB4v3AJWqSweQ1iThvyS/QgT5TriLFp+HDwkHvqczCPz/
	 hO3FTVsLqDzpd/v1RC/t5pKxpzJV70ubE1LFjrFsnPRZVoPLb71r7tigIsa2oIGa9vSrX
	 6bH9iNvBmEZXC7eY6Kyzj2LUVTHC0j8cBiXfw9i7bB29XbccA6gP/jyDqh/unW/WAtFUA
	 NFVsx2t9X/FmtCtsKF6o7Pk5taURJQxeAru3i97zMN6F6e3GMjud5a0d34qiiBo/hLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TQ8krpQBdKGpgfeNEdyPOsNa69Nzmug5QL0Zs2E+3uM=;
	b=2MuRFV43eqcI8UT5kyFagP0W3L8AJIq/oM0nlecmD9pV2L0OM3EysyllJbT7HoOwCLP6
	 NgxKZk9GbnMTNmf3a0aH9YlkCQF8HSe3BzKkK9hwRJm9mNVie0d8Oj5ArhshZyYzOIC/0
	 1I5tSlt3o8FDoaM88uYRhWNtgPp2M6UtoXKXY03V5dpE/IHmkGLXoD+TNSo/pUT2TXB2x
	 LJ2mLwJmYtn5GyODYzE2Q5iNj6k0wQJrWvmlELaMbsJXqlJv94LGh13wL9qm5QlmajRlu
	 IBSwMBq0CZ/9ayvKRF1uLCjywjtwY1muEK2oB9zQnKN+3cIbwy/1PfWKjO8L0g3lfVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=ZiDp5cSh;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D9D606A32D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3D9D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=ZiDp5cSh
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso486188f8f.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:58:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796738280; x=1797343080; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TQ8krpQBdKGpgfeNEdyPOsNa69Nzmug5QL0Zs2E+3uM=;
        b=ZiDp5cShARoU+RZ7t89TwiNWU1NGkfBLYz7f/iUuCu6ivltknSGI688V/hOs6NQgkp
         JYfS6m6mjgVDWu39fMf6Ozcsx12pjyKKLC92Nrce3/MUM6HIVgoxYT7fCfHjbdFjdOoL
         SdlTshUyLtxNrVnmSNz/5yWaByPw6aeb87UPU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738280; x=1797343080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TQ8krpQBdKGpgfeNEdyPOsNa69Nzmug5QL0Zs2E+3uM=;
        b=P26M6qWFLwKus91Ci65Izr7JDpXQCUDq24588f1JnLJnkW4zN5nO3R6VgqlrrdXEl7
         WgnJYfOKNEuYmLTiz0dqXGDZw08XUNkiigAGdeRbnC87Am0VF1JOmfS/iP8UmVcH+Kxy
         oCJjqh3eKP9AUiLbaCL5mwbI/Zf3PfD9cbOiDbreuriY2MjZ+aCFzkuvuxpoGKJm6Tsa
         9TXCXjPt4GPIop7ty/1k8eVdWs/vSPjWQSAzPMI79owPkzfkWPv+LWhB5WG7dNyf7N/F
         YE0NQYJkdznzjCPhrNd4Ps/0QLLh9fhv9BndRUilyzGsAYweka3NmomZ5vFLNRi95F6G
         x7mw==
X-Gm-Message-State: APuU4Z/kAoRwRchPD8iwRC/cw8eDdOe2VXDzOW51zvKhIJGUHWpohO+7
	TxWNmKg6QNqXVLOa3PTR82ykDk8hwPhJOSKUvWmv5yZ8r5Fb9wAI8IRE2Oo7UCDVrsZGMmR9Xx5
	Z2KZMt4k=
X-Gm-Gg: AZFdTZfmth9kWe8fEJr1nCjpEoNv6nECwvXrLwEuKU1udbClOPgj4EljFsUSmvOH62L
	jOdsNJ2AVLJDYMWphhl6sM+oexsrU4WyW3gJMSk6tNWodUUrxajGLo1yKgkHdwD49sg2fYqtdgi
	7BQOR7s2x/r06Q1d1HAX+rqIS1kqpesg+BEd3xluixqAZnZz63JmE9o8uuoOunEKq1UQvqDWgPw
	WKzT32NKDBdPJ7w7eJRJLP03/d0of+BwF8M3HEWoqbbWqS0PumVGV/iptIQrDlJEzhxvlaFkA77
	1xzF+coguAhliDEf9WavsVLd3i7BgtK5Q8K4Hub8mh4W46OJ80D9wcX3w+HqiAJu5lIAD9uKaU7
	Yilolop+2XGBcwbRZ1rMkOQ2SKcgu7rwg5IiqqN9i0LeUtY6yLZoCW7znFLbWzWL9IQgZ9wd+6p
	4AH6piWCk9tbEi8FCsLfhsrp1pno0JteV6RtJpkJmBlrn9nskOQsbikQcUnOR9BoHM4wUtB+zir
	GeNpjs84DwJ4Cg09nJ4dBRDwwOf7om5WLrdXoeO8n++np13D362/j4W2xzu3zt66vnWS4iJ+Ue7
	QVRq/OKVPMDPYCVIGrl8mezez8+qX8u/QxxnxovKYfLVKPeVowT/jcUIl2MHWqKfRw==
X-Received: by 2002:a05:600c:628b:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bbeb8dc56amr287770335e9.20.1796738280309;
        Tue, 08 Dec 2026 05:58:00 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:c938:714f:97dd:e93e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07f66461sm56241755e9.5.2026.12.08.05.57.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:58:00 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v5 1/2] device: Run reverse service discovery on the bonded bearer
Date: Tue,  8 Dec 2026 14:57:54 +0100
Message-ID: <20261208135755.2128625-1-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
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

When a remote bonds with us, reverse service discovery is started after
DISCOVERY_TIMER, but it browses SDP whenever the device supports
BR/EDR, whichever bearer bonded. A dual-mode phone that connects and
bonds over LE is then paged for SDP while only LE is connected. A
browse on one bearer also makes a browse on the other fail with
-EBUSY, as there is a single request per device.

Keep the discovery timer and the browse request per bearer, and
discover SDP on BR/EDR and GATT on LE. Skip a bearer that is not
connected while the other one is: a BR/EDR link key derived from LE
pairing also completes bonding on BR/EDR, and it doesn't complete a
Pair request made over LE either. Cancelling a request now stops only
its own discovery, and the callbacks waiting for services run once SDP
completes.

Assisted-by: Claude:claude-opus-5-5
---
 src/device.c | 149 ++++++++++++++++++++++++++++++---------------------
 1 file changed, 88 insertions(+), 61 deletions(-)

diff --git a/src/device.c b/src/device.c
index 720b4af69..447f8a611 100644
--- a/src/device.c
+++ b/src/device.c
@@ -158,6 +158,8 @@ struct bearer_state {
 	uint8_t disconn_reason;
 	time_t last_seen;
 	time_t last_used;
+	unsigned int discov_timer;	/* reverse service discovery timer */
+	struct browse_req *browse;	/* service discovery request */
 };
 
 struct ltk_info {
@@ -247,9 +249,7 @@ struct btd_device {
 	bool		connectable;
 	bool		cable_pairing;
 	unsigned int	disconn_timer;
-	unsigned int	discov_timer;
 	unsigned int	temporary_timer;	/* Temporary/disappear timer */
-	struct browse_req *browse;		/* service discover request */
 	struct bonding_req *bonding;
 	struct authentication_req *authr;	/* authentication request */
 	uint8_t		bonding_status;
@@ -788,8 +788,10 @@ static void browse_request_free(struct browse_req *req)
 {
 	struct btd_device *device = req->device;
 
-	if (device->browse == req)
-		device->browse = NULL;
+	if (device->bredr_state.browse == req)
+		device->bredr_state.browse = NULL;
+	if (device->le_state.browse == req)
+		device->le_state.browse = NULL;
 
 	if (req->listener_id)
 		g_dbus_remove_watch(dbus_conn, req->listener_id);
@@ -883,9 +885,11 @@ static void browse_request_cancel(struct browse_req *req)
 
 	DBG("");
 
-	bt_cancel_discovery(btd_adapter_get_address(adapter), &device->bdaddr);
-
-	attio_cleanup(device);
+	if (req->type == BROWSE_SDP)
+		bt_cancel_discovery(btd_adapter_get_address(adapter),
+							&device->bdaddr);
+	else
+		attio_cleanup(device);
 
 	browse_request_free(req);
 }
@@ -929,8 +933,10 @@ static void device_free(gpointer user_data)
 	if (device->disconn_timer)
 		timeout_remove(device->disconn_timer);
 
-	if (device->discov_timer)
-		timeout_remove(device->discov_timer);
+	if (device->bredr_state.discov_timer)
+		timeout_remove(device->bredr_state.discov_timer);
+	if (device->le_state.discov_timer)
+		timeout_remove(device->le_state.discov_timer);
 
 	if (device->temporary_timer)
 		timeout_remove(device->temporary_timer);
@@ -2077,8 +2083,10 @@ void device_request_disconnect(struct btd_device *device, DBusMessage *msg)
 	if (device->bonding)
 		bonding_request_cancel(device->bonding);
 
-	if (device->browse)
-		browse_request_cancel(device->browse);
+	if (device->bredr_state.browse)
+		browse_request_cancel(device->bredr_state.browse);
+	if (device->le_state.browse)
+		browse_request_cancel(device->le_state.browse);
 
 	if (device->att_io) {
 		g_io_channel_shutdown(device->att_io, FALSE, NULL);
@@ -2661,7 +2669,7 @@ void btd_device_update_allowed_services(struct btd_device *dev)
 	/* If service discovery is ongoing, let the service discovery complete
 	 * callback call this function.
 	 */
-	if (dev->browse) {
+	if (dev->bredr_state.browse || dev->le_state.browse) {
 		ba2str(&dev->bdaddr, addr);
 		DBG("service discovery of %s is ongoing. Skip updating allowed "
 							"services", addr);
@@ -2802,7 +2810,7 @@ int btd_device_connect_services(struct btd_device *dev, GSList *services)
 	GSList *l;
 	uint8_t bdaddr_type;
 
-	if (dev->pending || dev->connect || dev->browse)
+	if (dev->pending || dev->connect || dev->bredr_state.browse)
 		return -EBUSY;
 
 	if (!btd_adapter_get_powered(dev->adapter))
@@ -2853,7 +2861,7 @@ DBusMessage *device_connect_profiles(struct btd_device *dev,
 	DBG("%s %s, client %s", dev->path, uuid ? uuid : "(all)",
 						dbus_message_get_sender(msg));
 
-	if (dev->pending || dev->connect || dev->browse)
+	if (dev->pending || dev->connect || dev->bredr_state.browse)
 		return btd_error_in_progress_str(msg, ERR_BREDR_CONN_BUSY);
 
 	if (!btd_adapter_get_powered(dev->adapter)) {
@@ -3207,7 +3215,7 @@ static void browse_request_complete(struct browse_req *req, uint8_t type,
 
 	/* if successfully resolved services we need to free browsing request
 	 * before passing message back to connect functions, otherwise
-	 * device->browse is set and "InProgress" error is returned instead
+	 * the bearer's browse is set and "InProgress" error is returned instead
 	 * of actually connecting services
 	 */
 	msg = dbus_message_ref(req->msg);
@@ -3252,7 +3260,7 @@ static void device_svc_resolved(struct btd_device *dev, uint8_t browse_type,
 						uint8_t bdaddr_type, int err)
 {
 	struct bearer_state *state = get_state(dev, bdaddr_type);
-	struct browse_req *req = dev->browse;
+	struct browse_req *req = state->browse;
 
 	DBG("%s err %d", dev->path, err);
 
@@ -3289,7 +3297,10 @@ static void device_svc_resolved(struct btd_device *dev, uint8_t browse_type,
 	if (req)
 		browse_request_complete(req, browse_type, bdaddr_type, err);
 
-	while (dev->svc_callbacks) {
+	/* The callbacks wait for SDP, see device_wait_for_svc_complete(): GATT
+	 * over BR/EDR also resolves with BDADDR_BREDR.
+	 */
+	while (browse_type == BROWSE_SDP && dev->svc_callbacks) {
 		struct svc_callback *cb = dev->svc_callbacks->data;
 
 		if (cb->idle_id > 0)
@@ -5665,8 +5676,10 @@ void device_remove(struct btd_device *device, gboolean remove_stored)
 		device_cancel_bonding(device, status);
 	}
 
-	if (device->browse)
-		browse_request_cancel(device->browse);
+	if (device->bredr_state.browse)
+		browse_request_cancel(device->bredr_state.browse);
+	if (device->le_state.browse)
+		browse_request_cancel(device->le_state.browse);
 
 	while (device->services != NULL) {
 		struct btd_service *service = device->services->data;
@@ -6371,7 +6384,7 @@ static void att_disconnected_cb(int err, void *user_data)
 
 	DBG("");
 
-	if (device->browse)
+	if (device->le_state.browse)
 		goto done;
 
 	DBG("%s (%d)", strerror(err), err);
@@ -6399,7 +6412,7 @@ done:
 
 static void register_gatt_services(struct btd_device *device)
 {
-	struct browse_req *req = device->browse;
+	struct browse_req *req = device->le_state.browse;
 	GSList *services = NULL;
 
 	if (!bt_gatt_client_is_ready(device->client))
@@ -6804,8 +6817,8 @@ static void att_connect_cb(GIOChannel *io, GError *gerr, gpointer user_data)
 			adapter_connect_list_add(device->adapter, device);
 		}
 
-		if (device->browse)
-			browse_request_complete(device->browse,
+		if (device->le_state.browse)
+			browse_request_complete(device->le_state.browse,
 						BROWSE_GATT,
 						device->bdaddr_type,
 						-ECONNABORTED);
@@ -6931,15 +6944,17 @@ static struct browse_req *browse_request_new(struct btd_device *device,
 							DBusMessage *msg)
 {
 	struct browse_req *req;
+	struct bearer_state *state = type == BROWSE_SDP ?
+				&device->bredr_state : &device->le_state;
 
-	if (device->browse)
+	if (state->browse)
 		return NULL;
 
 	req = g_new0(struct browse_req, 1);
 	req->device = device;
 	req->type = type;
 
-	device->browse = req;
+	state->browse = req;
 
 	if (!msg)
 		return req;
@@ -7058,16 +7073,7 @@ static int device_browse_sdp(struct btd_device *device, DBusMessage *msg)
 static gboolean device_is_browsing(struct btd_device *device,
 					uint8_t bdaddr_type)
 {
-	if (!device->browse)
-		return FALSE;
-
-	if (bdaddr_type == BDADDR_BREDR && device->browse->type == BROWSE_SDP)
-		return TRUE;
-
-	if (bdaddr_type != BDADDR_BREDR && device->browse->type == BROWSE_GATT)
-		return TRUE;
-
-	return FALSE;
+	return get_state(device, bdaddr_type)->browse != NULL;
 }
 
 void device_cancel_browse(struct btd_device *device, uint8_t bdaddr_type)
@@ -7085,12 +7091,13 @@ void device_cancel_browse(struct btd_device *device, uint8_t bdaddr_type)
 	else
 		attio_cleanup(device);
 
-	browse_request_free(device->browse);
+	browse_request_free(get_state(device, bdaddr_type)->browse);
 }
 
 int device_discover_services(struct btd_device *device,
 				uint8_t bdaddr_type, DBusMessage *msg)
 {
+	struct bearer_state *state = get_state(device, bdaddr_type);
 	int err;
 
 	if (bdaddr_type == BDADDR_BREDR)
@@ -7098,9 +7105,9 @@ int device_discover_services(struct btd_device *device,
 	else
 		err = device_browse_gatt(device, msg);
 
-	if (err == 0 && device->discov_timer) {
-		timeout_remove(device->discov_timer);
-		device->discov_timer = 0;
+	if (err == 0 && state->discov_timer) {
+		timeout_remove(state->discov_timer);
+		state->discov_timer = 0;
 	}
 
 	return err;
@@ -7442,16 +7449,22 @@ bool device_is_connectable(struct btd_device *device)
 	return state->connectable;
 }
 
-static bool start_discovery_cb(gpointer user_data)
+static bool start_sdp_discovery_cb(gpointer user_data)
 {
 	struct btd_device *device = user_data;
 
-	if (device->bredr)
-		device_browse_sdp(device, NULL);
-	else
-		device_browse_gatt(device, NULL);
+	device->bredr_state.discov_timer = 0;
+	device_browse_sdp(device, NULL);
+
+	return FALSE;
+}
+
+static bool start_gatt_discovery_cb(gpointer user_data)
+{
+	struct btd_device *device = user_data;
 
-	device->discov_timer = 0;
+	device->le_state.discov_timer = 0;
+	device_browse_gatt(device, NULL);
 
 	return FALSE;
 }
@@ -7551,6 +7564,8 @@ void device_bonding_complete(struct btd_device *device, uint8_t bdaddr_type,
 	struct bonding_req *bonding = device->bonding;
 	struct authentication_req *auth = device->authr;
 	struct bearer_state *state = get_state(device, bdaddr_type);
+	struct bearer_state *other = bdaddr_type == BDADDR_BREDR ?
+				&device->le_state : &device->bredr_state;
 	int err;
 
 	DBG("bonding %p status 0x%02x", bonding, status);
@@ -7589,6 +7604,14 @@ void device_bonding_complete(struct btd_device *device, uint8_t bdaddr_type,
 
 	device_set_paired(device, bdaddr_type);
 
+	/* A key derived for the other bearer (CTKD) doesn't complete the
+	 * pairing request: it is handled as a remote bonding, whose reverse
+	 * discovery runs only if that bearer is connected.
+	 */
+	if (bonding && (bonding->bdaddr_type == BDADDR_BREDR) !=
+					(bdaddr_type == BDADDR_BREDR))
+		bonding = NULL;
+
 	/* If services are already resolved just reply to the pairing
 	 * request
 	 */
@@ -7625,18 +7648,22 @@ void device_bonding_complete(struct btd_device *device, uint8_t bdaddr_type,
 						DBUS_TYPE_INVALID);
 		}
 		bonding_request_free(bonding);
-	} else if (!state->svc_resolved) {
-		if (!device->browse && !device->discov_timer &&
-				btd_opts.reverse_discovery) {
-			/* If we are not initiators and there is no currently
-			 * active discovery or discovery timer, set discovery
-			 * timer */
-			DBG("setting timer for reverse service discovery");
-			device->discov_timer = timeout_add_seconds(
-							DISCOVERY_TIMER,
-							start_discovery_cb,
-							device, NULL);
-		}
+	} else if (!state->svc_resolved && !state->browse &&
+			!state->discov_timer &&
+			(state->connected || !other->connected) &&
+			btd_opts.reverse_discovery) {
+		/* If we are not initiators and there is no currently
+		 * active discovery or discovery timer, set discovery
+		 * timer on the bearer that was bonded. Skip it if it is
+		 * not connected but the other bearer is: its key was
+		 * derived over that one (CTKD).
+		 */
+		DBG("setting timer for reverse service discovery");
+		state->discov_timer = timeout_add_seconds(DISCOVERY_TIMER,
+					bdaddr_type == BDADDR_BREDR ?
+					start_sdp_discovery_cb :
+					start_gatt_discovery_cb,
+					device, NULL);
 	}
 }
 
@@ -7674,12 +7701,12 @@ unsigned int device_wait_for_svc_complete(struct btd_device *dev,
 	if (state->svc_resolved || !btd_opts.reverse_discovery)
 		cb->idle_id = g_idle_add(svc_idle_cb, cb);
 	else {
-		if (dev->discov_timer > 0)
-			timeout_remove(dev->discov_timer);
+		if (dev->bredr_state.discov_timer > 0)
+			timeout_remove(dev->bredr_state.discov_timer);
 
-		dev->discov_timer = timeout_add_seconds(
+		dev->bredr_state.discov_timer = timeout_add_seconds(
 						0,
-						start_discovery_cb,
+						start_sdp_discovery_cb,
 						dev, NULL);
 	}
 

base-commit: 96e805a6b6bb052d4d2e3d73dc2b703f298b0349
-- 
2.43.0

