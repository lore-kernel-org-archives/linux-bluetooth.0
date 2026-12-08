Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745683;
	b=P7kDTQyyG9O4TLCNTWTM2zJQcwbeHXwuJPPbzjxyEZnsFJt9MIXoUmOJeWN0rqelwIRv
	 EydFZZOutvqiIr1xTrbvwWwsTj10FSCXVdCLI4jrRbc9cY22QyWXbpW/+HhliIyW3YDrS
	 H6wzOFqcgPJI2sUndWrIhnCg4AviKe9jJw49v7A9/kqrqYNmRAjFd901ILKY6M6z+WZar
	 TBBudVfQC4j71VxsQE63R+SjAnZ+4BtqHqORNx7PLAfb26B+xWlCS08VxgJbbIhZ0RZYs
	 8/suL1jpNDSREqC91qZPcR7U2CUMvrLR1U0vG5GaI+u+aXgFbcU1iXRRA31xNChobdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8ltPvWT7ynuRpYJ2UxItE9iqDWLeWkt9xzRwpV96bwk=;
	b=1qqXPY+mH2aZFJs40Sqm3ApScufBaO8a8rAAkb9YAwu1AvcuG5hZC/dyCNcvAAsPsKqu
	 XM7yLn6qI8VMPjrYyIcG4EFERCd9kh2q9EMY2To75dkvSGLeEe0gnKXY/4UPFyOMHuEOx
	 8z5jlxJ6IuGPzC47ZxZ3mwOFhpUo1sQAoI3rZDLgf0QL6OkEhiAYLoTlCh2LyEj5m0ARI
	 n6cowg7jvUSPZYbB+7vvFTcI3uPrwGaXyEgyfa5VQIOBxptlFexq3F5mQrdXw3GRHoCFo
	 uWyuIz8OydHiJGc8cJl9NGaZmsV0BJmgVkKHoyTqX4yQypFcxDer/jgZxeqCdcXtpWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bt9gnK64;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28DF1606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28DF1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bt9gnK64
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f04986986aso744e0c.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745682; x=1797350482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8ltPvWT7ynuRpYJ2UxItE9iqDWLeWkt9xzRwpV96bwk=;
        b=Bt9gnK64wH1YB6I379kpzm7rYXuVqdEIvFOiLupBGYGszyYmDQ5VQ3hV6HtCJTYqD4
         bOorFfqBCUpPRBZ0bClJglu9ByuRXOCzaxyd7rQNRMLzYnmo33SizYaQ3xZUx49VMCxr
         yiTzt3U3rejol3qpP5m7v5FqW5j2XaWpDXv0II5Kv02ym+KErhsUWyF5nHSCPu9IT7ci
         AxI2k5klVaVXaDPbjwjgY9fa9dPwf0RjlldEvW3DQTjhtKWHB9kmJSwyLqO6jfk9uQic
         8t0w9vGh29E5+/e/uMIR3C4BBno80mxY1MYv36zH/SmBbe4LhI1UByLzQhRVtUe08Lmc
         6Ehg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745682; x=1797350482;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8ltPvWT7ynuRpYJ2UxItE9iqDWLeWkt9xzRwpV96bwk=;
        b=XfcBlcRkhqFOgt5IcbluH0eZhbii1+8Q+TdI1FmiM5DIDNm23U4pw6Qey464h90F4U
         /W6wd9xM5UxKM+KWykwj3M08Oq9TNS4L8klwUwZpB8D9QGkF5btXmdMCuxh6Qutb0UCy
         SCZqIObzSD8qmZ52C8ppfpkup61eNJViP6JJxdC5VwKuU9jn91fN35zknxyf3cvRVkFA
         B9X986U85eyFmzHBvMOTw43s9pvKCrxaGMNX9n+Dsj+P3XynDjqDPT4DHjq9mjvRmSTL
         0p0soaBbtmfXeJl6R4QqWdyTI41++Cf6+0wWMgE6UP2GkD5MHRb8yNI5zWgOEODauEUm
         Ld6w==
X-Gm-Message-State: AB4q+uHHkY516vQcCV1HfFKuaiSX4HQAAOoEVVqxJQbiTeJ2tvSFaX7y
	GtF2I7qFU8SkBXydxmCTd1EjS5pXbHbwZKJqUc+vcnUKRSzHFIbf2tu25jSDJcld
X-Gm-Gg: AZFdTZcXCoEQx07zgDogUqDJGJb24gLmwO1ykIu1S20HoaH81a5fItvV74bypP2qd4j
	9fVYc8mKiUSD7Ul7iRTMf3wjWrBfAuVT/1oMU5CWzrJL4Ost8Nk6r6n6cKZwMFki+rg42ht2i0N
	YFBmAHj/G+EcEyOqZMOTcHhhyatWaDyac1DH8j8BJ9SoczEKGitD/54ovo+pdDD7rrB+9gYl82I
	+0Wb4ErBoyfjVh5Jyfwp5uT9DpA7lTZRmrWZFXAFEOfHE4jWxddhWjCKyduQ0HEviXvEeAqrvXH
	MXqDT9EQg1A+pkoEcF0oj8PYxRkjQoekE7RkL8HDaY1HyhOaPEFHd9uONmTV8dSKWqpbZ0cLPDY
	wT5LrNJjrT2feoS3vrf8UdQy10TdgJXcHf3Pvs0e7N3n3A/mhsrBrenMhMaOcxMQ0xr1yZEaXf0
	gQlQ7WUANsLG72Q0+8Vuwz93IATi+RY/tGH3CpkgmUGEnaohDROyq7PZ10lhD2OZna/TzI0ei0s
	iuKe186CVxIfafndu/F5asUXuL8osrAnnf02kBWk5ncls4E3kYyxdQNVpeAp43DTKlNyIThAajh
	lvjvJiwugRyVg9KKxIxJP+uJla8pI3EgYc5zfjt9cMNrUp2CwQqeoK7lN56wiDaelnC+RO72Ooq
	T+RimgbPPAzbknPpkz0iZnZVaUeSi1NsYwZM4tFO4bV9Iq9vj8gPwYpI=
X-Received: by 2002:a05:6123:107:b0:5f0:3bad:1a03 with SMTP id 71dfb90a1353d-5f03bad35ebmr5133583e0c.9.1796745681587;
        Tue, 08 Dec 2026 08:01:21 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22db0418sm6893830241.4.2026.12.08.08.01.20
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:01:20 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 2/3] asha: Use btd_device_get_conn_params for connection interval
Date: Tue,  8 Dec 2026 11:01:09 -0500
Message-ID: <20261208160110.2561649-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208160110.2561649-1-luiz.dentz@gmail.com>
References: <20261208160110.2561649-1-luiz.dentz@gmail.com>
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

