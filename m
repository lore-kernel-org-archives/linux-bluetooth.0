Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673270;
	b=DoyhsixK+7Q/bhAnKQbm1rvnFEkzcOgASNBTkrOGx4QkWcpi2b1jzXHw5xoi6lMWSNfz
	 1m4+ngILDU90IiL4N7yo7B7gP+rYAzozQTogwcCMbtlOR6tcQyJgYVQaDScnttYFAdpob
	 3XPxnfPc4ziJYkyHFcrZsppIPQJ2DRxV9fxX2E11SB17Nt9tjOe5ISU9jCMTu4VLUbwGn
	 VL+vfZacSrRovmiTIXy2EzuOovO126FzkzDiYhO+fGKND+7Oez5BzoxT/eX09RAMrljb4
	 m7LqGyQEeUwbxbqL3kTS2YW/x0yiGmwB+wqsCL1TsfeAxfpWoVeXCvWXXpTWVQEvFFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8ltPvWT7ynuRpYJ2UxItE9iqDWLeWkt9xzRwpV96bwk=;
	b=EIWbC+HwCjmEcslHkWzrXG0pwyeMP+JSZS7dU9daRpohS4S2RI+QS/mMvYR1NDos9Ly5
	 8HNZbVUWjOrHXubIVffzWLalrMZiXh7JobdRUYanZ6NmtrtJE9JbuaEjgGaT35JEm6xdP
	 SzfDQXkDJYxjGzNbpPPFHVKiwyiSvuxUD49IfSddguwqYAv3yWFmxZKmE04BtNTEkuVbM
	 3HqaasMVFT22f251wOgnHEMFnMLOxZsWD/I4kaej/OitdA+P1Giqdwc59e6eAnq82Gykm
	 uGOqXGXcL+1SIu/lzVTXMEPXEy5yvJonwCRlvL3I2h+8Rn9dkRcBf/5Y2ZD1rwSICXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KR0CLw9R;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 222A3606A333
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 19:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 222A3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KR0CLw9R
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f0230648f1so931200e0c.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 11:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673269; x=1797278069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8ltPvWT7ynuRpYJ2UxItE9iqDWLeWkt9xzRwpV96bwk=;
        b=KR0CLw9R+1kjR/ezJFRpjJQ1sByazx9jLKjL5IyvHLuAYl3fqhwQqqvVrbPTvwnw1R
         rg1/bcWiTyOOo0Lu0DclCcBYBiYlCb8sCg1GnG5g+YDQX3VL/MQrB6q9aa4lMwdLVFF+
         A1Ss79JXBDbiEEJhJwAzEqcaFvFtEGISJQVizXaUnlqfMzMyzCNt+eTRXgRDfjbPNk/T
         fPbfPiLOrHoVO8rEfq0lgFRADsiVspf9CZcoeJ9X6sMJAMpUmsfkoXVflKGfmbfvZgO9
         8FdcqUMCPXx7NrtI30UfWKxa9ZqJbfvPLT0bFq4iqLkKVMSD3P7ZT+btbQz+eIDTDf+I
         1pYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673269; x=1797278069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8ltPvWT7ynuRpYJ2UxItE9iqDWLeWkt9xzRwpV96bwk=;
        b=h3mYpZzPhAS6HVPNGmimnGmzBee7TJI1VoEDYXh1DipBRqExR4YxefHbxDjQ9QdLXe
         +TXnynBEyWzV1z72mwU1semIDO9gfNZdGq70FaIFcLPRt3Dw0X5t8Fvt4NgnWhhnSm5F
         ziSl6aYNhreAqMLqO+4Gy0KIy28YdIAjgAHt7j0+mpf1Rg9YsGDICYkXxULHMXfYKw2p
         k7rZuvP4104JxYNByCrhptswEXwBJG58i1sNvbdZvWLuSl9Dz7ELkEjGuC0YswMez2lX
         f1ODjSZXp5SPl4kMNRINromOGuxBfBIuCce5uGlA1rK1hyuC72nUpY0Ee0tic5fjKQS0
         DPsQ==
X-Gm-Message-State: AB4q+uGr2HFvOQhQhL1kbzm+AZPEhOsFBEZtJ7RSSN546u66MtLJF/8m
	CgW7XR3bsj66cIhAseJuEjYXtlysNhQXAF4kaTcysqYCb4uupXY7PMBx6u1o6KyARRE=
X-Gm-Gg: AZFdTZdKg31wpdtM8e5pk21AVrFzgVIzQz12TIq2fhy2yKi+BsDRLdqAMKQJ879Xu6p
	X7jwor9NiDJe2HvWPoRkOU807MAxZcUYS6bB9vGb44wFI0vhfdNRws4eiEHGSnQ1vTMxAqeR1YN
	+q6R6JNsotMbN7yF7rtpFmsJXIUtBAsVnwTq86b8kUztjaPxMJLzzKRW1wRU/X10tXWhuBzQBZC
	58TCTuGQ4RXOi7fYui0X9xMXPrVb6EsA246MPqyizYifJF7t8cZ9mA83fCw+t4vQ9XL74DXDTGB
	o+rIXvFEu/hlOfZ3BAJ0lKCka4sNTW767+pIFkq1MxGxNAdONVH2g8SOvcEwUycl8JTgCGPfNFh
	Ze7gz+pzJMXGnOLHy9N2ofEdVga/P46CIkzJ0NZDh6ZLqT6iXWF8YF7qj9XJPfLcYJPOCzLnUKE
	MQUENEPwV6OLkwss+E43UNrIosukIacsWi+lCOXkQw8ophQI7SdGHmh2bH0oIDzitR7B7InKsdl
	dHVtT3UD0pP0/AjmXElYiX410VkUo+N8NGfbOv0sC5AnVq7GkqxJ90pLwhg9YbjDX9OlLXTrY/z
	doL3ydw8yp1esWZa+LohKePZuJGR8kDIsWOsZrCN5Hkd19oE3GWcZ45EJZddq7RcKTtSwYsm3iy
	F93CqYQSp7ng44F2uSrgXFC+FExa04yOAm5YFUsDuYoVZL5npgr8g+VA=
X-Received: by 2002:a05:6122:c94:b0:5e1:c1c8:9ff9 with SMTP id 71dfb90a1353d-5f01cdf5f6amr10230135e0c.2.1796673268904;
        Mon, 07 Dec 2026 11:54:28 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f03fbbaf79sm1352057e0c.7.2026.12.07.11.54.28
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:54:28 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 3/5] asha: Use btd_device_get_conn_params for connection interval
Date: Mon,  7 Dec 2026 14:54:15 -0500
Message-ID: <20261207195417.2245741-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207195417.2245741-1-luiz.dentz@gmail.com>
References: <20261207195417.2245741-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Replace the raw HCI socket used to observe connection events with the
connection parameters already tracked by the daemon, so the plugin no
longer requires a per-adapter raw socket.

This requires a kernel that sends MGMT_EV_CONN_SUBRATE on LE connection
and connection update, introduced by commit 0c0c3d785643 ("Bluetooth:
MGMT: Send Connection Subrate on LE connection and update"); with older
kernels the connection interval is not notified to the remote.

Assisted-by: OpenCode:claude-opus-5.5
---
 profiles/audio/asha.c | 237 ++++--------------------------------------
 1 file changed, 18 insertions(+), 219 deletions(-)

diff --git a/profiles/audio/asha.c b/profiles/audio/asha.c
index e6a9ded628b1..c59324848233 100644
--- a/profiles/audio/asha.c
+++ b/profiles/audio/asha.c
@@ -39,11 +39,6 @@
 #include "src/profile.h"
 #include "src/service.h"
 #include "src/shared/util.h"
-#include "src/shared/queue.h"
-#include "src/shared/hci.h"
-#include "src/shared/att.h"
-#include "src/shared/gatt-client.h"
-#include "monitor/bt.h"
 
 #include "profiles/audio/asha.h"
 #include "profiles/audio/media.h"
@@ -56,17 +51,8 @@
 /* The default of 672 does not work */
 #define ASHA_CONNECTION_MTU 512
 
-/* HCI handles include zero; a zero cached interval means unknown. */
-#define ASHA_NUM_HANDLES 0x0f00
-
-struct asha_adapter {
-	struct btd_adapter *adapter;
-	struct bt_hci *hci;
-	uint16_t intervals[ASHA_NUM_HANDLES];
-};
-
-static struct queue *asha_adapters;
-static struct queue *asha_streams;
+/* Connection interval units: microseconds to 1.25 ms */
+#define ASHA_INTERVAL_UNIT 1250
 
 struct bt_asha_device {
 	struct bt_asha *asha;
@@ -79,203 +65,22 @@ struct bt_asha_device {
 	unsigned int resume_id;
 };
 
-static bool match_adapter(const void *data, const void *user_data)
+static void asha_send_interval(struct bt_asha_device *asha_dev)
 {
-	const struct asha_adapter *data_adapter = data;
+	uint32_t interval;
 
-	return data_adapter->adapter == user_data;
-}
-
-static bool asha_get_handle(struct bt_asha_device *asha_dev, uint16_t *handle)
-{
-	struct bt_att *att;
-	struct l2cap_conninfo info;
-	socklen_t len = sizeof(info);
-	int fd;
-
-	if (!asha_dev->asha->client)
-		return false;
-
-	att = bt_gatt_client_get_att(asha_dev->asha->client);
-	fd = bt_att_get_fd(att);
-
-	/* The ATT socket identifies this link even when CoC is not open. */
-	if (fd < 0 || getsockopt(fd, SOL_L2CAP, L2CAP_CONNINFO,
-							&info, &len) < 0) {
-		DBG("Could not read ASHA connection handle");
-		return false;
-	}
-
-	if (len != sizeof(info) || info.hci_handle >= ASHA_NUM_HANDLES)
-		return false;
-
-	*handle = info.hci_handle;
-	return true;
-}
-
-static void asha_notify_interval(struct bt_asha_device *asha_dev,
-					uint16_t handle, uint16_t interval)
-{
-	/* Only announce an interval observed on this connection. */
-	if (!interval)
+	if (!btd_device_get_conn_params(asha_dev->device, &interval, NULL,
+								NULL, NULL))
 		return;
 
-	DBG("ASHA connection h%u interval %u", handle, interval);
+	interval /= ASHA_INTERVAL_UNIT;
+
+	DBG("ASHA connection interval %u", interval);
 
 	if (!bt_asha_set_connection_interval(asha_dev->asha, interval))
 		DBG("Could not send ASHA connection interval notification");
 }
 
-static void asha_send_interval(struct bt_asha_device *asha_dev)
-{
-	struct asha_adapter *data;
-	uint16_t handle;
-
-	data = queue_find(asha_adapters, match_adapter,
-					device_get_adapter(asha_dev->device));
-	if (!data || !asha_get_handle(asha_dev, &handle))
-		return;
-
-	asha_notify_interval(asha_dev, handle, data->intervals[handle]);
-}
-
-struct interval_update {
-	struct asha_adapter *adapter;
-	uint16_t handle;
-};
-
-static void asha_update_stream(void *data, void *user_data)
-{
-	struct bt_asha_device *asha_dev = data;
-	struct interval_update *update = user_data;
-	uint16_t handle;
-
-	if (device_get_adapter(asha_dev->device) != update->adapter->adapter ||
-			!asha_get_handle(asha_dev, &handle) ||
-			handle != update->handle)
-		return;
-
-	asha_notify_interval(asha_dev, handle,
-					update->adapter->intervals[handle]);
-}
-
-static void asha_update_interval(struct asha_adapter *data, uint16_t handle,
-							uint16_t interval)
-{
-	struct interval_update update = { .adapter = data, .handle = handle };
-
-	if (handle >= ASHA_NUM_HANDLES)
-		return;
-
-	data->intervals[handle] = interval;
-	queue_foreach(asha_streams, asha_update_stream, &update);
-}
-
-static void asha_conn_update(const void *param, uint8_t size, void *user_data)
-{
-	const struct bt_hci_evt_le_conn_update_complete *ev = param;
-
-	if (size != sizeof(*ev) || ev->status)
-		return;
-
-	asha_update_interval(user_data, get_le16(&ev->handle),
-						get_le16(&ev->interval));
-}
-
-static void asha_conn_complete(const void *param, uint8_t size, void *user_data)
-{
-	const struct bt_hci_evt_le_conn_complete *ev = param;
-
-	if (size != sizeof(*ev) || ev->status)
-		return;
-
-	asha_update_interval(user_data, get_le16(&ev->handle),
-						get_le16(&ev->interval));
-}
-
-static void asha_enhanced_conn_complete(const void *param, uint8_t size,
-							void *user_data)
-{
-	const struct bt_hci_evt_le_enhanced_conn_complete *ev = param;
-
-	if (size != sizeof(*ev) || ev->status)
-		return;
-
-	asha_update_interval(user_data, get_le16(&ev->handle),
-						get_le16(&ev->interval));
-}
-
-static void asha_disconn_complete(const void *param, uint8_t size,
-							void *user_data)
-{
-	const struct bt_hci_evt_disconnect_complete *ev = param;
-	struct asha_adapter *data = user_data;
-	uint16_t handle;
-
-	if (size != sizeof(*ev) || ev->status)
-		return;
-
-	handle = get_le16(&ev->handle);
-
-	if (handle < ASHA_NUM_HANDLES)
-		data->intervals[handle] = 0;
-}
-
-static int asha_adapter_probe(struct btd_profile *profile,
-						struct btd_adapter *adapter)
-{
-	struct asha_adapter *data;
-
-	data = new0(struct asha_adapter, 1);
-	data->adapter = adapter;
-	data->hci = bt_hci_new_raw_device(btd_adapter_get_index(adapter));
-
-	if (!data->hci)
-		goto fail;
-
-	if (!bt_hci_register_subevent(data->hci, BT_HCI_EVT_LE_CONN_COMPLETE,
-					asha_conn_complete, data, NULL) ||
-		!bt_hci_register_subevent(data->hci,
-					BT_HCI_EVT_LE_ENHANCED_CONN_COMPLETE,
-				asha_enhanced_conn_complete, data, NULL) ||
-		!bt_hci_register_subevent(data->hci,
-					BT_HCI_EVT_LE_CONN_UPDATE_COMPLETE,
-					asha_conn_update, data, NULL) ||
-		!bt_hci_register(data->hci, BT_HCI_EVT_DISCONNECT_COMPLETE,
-					asha_disconn_complete, data, NULL))
-		goto fail;
-
-	if (!asha_adapters)
-		asha_adapters = queue_new();
-
-	queue_push_tail(asha_adapters, data);
-	return 0;
-
-fail:
-	bt_hci_unref(data->hci);
-	free(data);
-	return -EIO;
-}
-
-static void asha_adapter_remove(struct btd_profile *profile,
-						struct btd_adapter *adapter)
-{
-	struct asha_adapter *data;
-
-	data = queue_remove_if(asha_adapters, match_adapter, adapter);
-
-	if (!data)
-		return;
-
-	bt_hci_unref(data->hci);
-	free(data);
-
-	if (queue_isempty(asha_adapters)) {
-		queue_destroy(asha_adapters, NULL);
-		asha_adapters = NULL;
-	}
-}
-
 static char *make_endpoint_path(struct bt_asha_device *asha_dev)
 {
 	char *path;
@@ -577,11 +382,6 @@ static int asha_source_device_probe(struct btd_service *service)
 	asha_dev->asha = bt_asha_new();
 	asha_dev->io = NULL;
 
-	if (!asha_streams)
-		asha_streams = queue_new();
-
-	queue_push_tail(asha_streams, asha_dev);
-
 	btd_service_set_user_data(service, asha_dev);
 
 	return 0;
@@ -603,13 +403,6 @@ static void asha_source_device_remove(struct btd_service *service)
 		return;
 	}
 
-	queue_remove(asha_streams, asha_dev);
-
-	if (queue_isempty(asha_streams)) {
-		queue_destroy(asha_streams, NULL);
-		asha_streams = NULL;
-	}
-
 	bt_asha_free(asha_dev->asha);
 	g_free(asha_dev);
 }
@@ -735,6 +528,14 @@ static int asha_source_disconnect(struct btd_service *service)
 	return 0;
 }
 
+static void asha_source_conn_params_changed(struct btd_service *service)
+{
+	struct bt_asha_device *asha_dev = btd_service_get_user_data(service);
+
+	if (asha_dev)
+		asha_send_interval(asha_dev);
+}
+
 static struct btd_profile asha_source_profile = {
 	.name		= "asha-source",
 	.priority	= BTD_PROFILE_PRIORITY_MEDIUM,
@@ -742,15 +543,13 @@ static struct btd_profile asha_source_profile = {
 	.remote_uuid	= ASHA_PROFILE_UUID,
 	.experimental	= true,
 
-	.adapter_probe	= asha_adapter_probe,
-	.adapter_remove	= asha_adapter_remove,
-
 	.device_probe	= asha_source_device_probe,
 	.device_remove	= asha_source_device_remove,
 
 	.auto_connect	= true,
 	.accept		= asha_source_accept,
 	.disconnect	= asha_source_disconnect,
+	.conn_params_changed = asha_source_conn_params_changed,
 };
 
 static int asha_init(void)
-- 
2.56.1

