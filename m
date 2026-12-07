Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673271;
	b=xNRVYvuNPbxNZXI5zJnMCqJQMRIMoqqrL2bF9UhK1tzApuGCh9HsA8EGlbYes/FXBPaA
	 1Fh0O865utBTJm2Kj8m2AFwH3ZG5r/3WlC3nnhD2WaNUKK455XYLFdX0KckyBf15sd0hG
	 czqp/NXsJKI12Zl9EnWg8HGXZQp6LXJ+OowoWokCYyCY4v1dMKfzBhbSaM76uZnrgoUBq
	 tjzNmK7lRAvdLrJd/FSE2qpske8Qw1Z1l+MXrdq8NsQNDNiccSpejahQ8Nn1AF8fmU+S/
	 Oh3lO+GpWe/eFt+XZYj7Xkt87zsr7bogP2fNeO2KCKbZkDOgV8yrL5DgqGbcYJVjPDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sTB+O+TpkIxse4fZQI3//gthDeZL+o2wSjFxWYl0rac=;
	b=VwFZEoLXkC6rmGFz06NOcQzS2duvoRq0MxBqI46BY5Hj9bq4Pr8NRXnA2qCdgS/NEdw4
	 XYqKSJw97cWC7SsLy3gmemuwn6kkF5vANLtIWlNBxQEPic6wnvRDPdgiL0JQKgDkmlxUp
	 hKm5iAH25WC6XbMLp5B5iVeI1S/3QEecaga9EOVKgmztFr+brcotWKudnxfmmxmpWIMmE
	 aX962EIEiHP0FGK+P6As9v8We6HFmf7sLPYEcEbvsSd23g4mrN5PyAnZyzMGs0rJj++pM
	 HaT+d10cO6Wgz+U1WQ4rJmOQOtNynStTGRDmdxRqAKljPvH8D09DrXIYEJco9t2GkqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eotue34l;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC019606A330
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 19:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC019606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eotue34l
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f0339ec561so631236e0c.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 11:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673270; x=1797278070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sTB+O+TpkIxse4fZQI3//gthDeZL+o2wSjFxWYl0rac=;
        b=Eotue34le4ssoHFmKXGHGWRZDp1W5DkejULh+emfW25IWDsuwNas7OPW2Mp9wYHh1h
         b+aZL42OJwLu84xdl+Z7geSMvuvav3tqtNPh23wyXTUtipZ8TssXErnT07bsWTI4mOOU
         MREzp+z0YlyqJdm/Z1lQ4Rf2CxKTN9R/SPyQIkvVbaMqbZwT9svlvsBNmJQ+BGb+vB4l
         0KbW71fCQ0OFeCDt1CZkUsr55TqXIyE5yE6N8udhdzkEdvk+ddq20NVIW+I1t+KkPkhG
         Ek9iBuo1edGM1+GnuA73CFtw2kayVMMkhl1w3iryyLOBIg//CDLzuIip7TV1BVhA21CZ
         qRuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673270; x=1797278070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sTB+O+TpkIxse4fZQI3//gthDeZL+o2wSjFxWYl0rac=;
        b=P8olq612iybjblBHKXLotnbJ9aqjccFM98nxi+3+Ya8kFoTfQWY3HyacUa8xLbiBl/
         tPfupU0+Gf5/+0iPW1H8eEn6tnEbBSYMCWoYXm1fZtITCiUrcw57aKrdMjWbCF7d76bC
         dwv4fXaCcKbBqPPokXn9NReqV1xjGxqlz5+rk7pLDNwj5Z8xTDRe/NaSSSDm6TsAmBhU
         XGbMFYtowRbH+yGCNvUPKK9hH49qJbhapri6l7on2rvRqrURonY1GMpTj9Oci2zcB2O4
         xE1P3+z4YatrENrxUmP8Lsx0qo55CeK0DPxOa4rTLmhoX6wnNT0OY3K0fYurmPaCvtNS
         XefQ==
X-Gm-Message-State: AB4q+uFmr8az3Ep2aPTqNRt11D5xVuAR8kHi/oaMANoYUEJuxhUHiEsv
	XgdgeQnADyaHopeVe4iCj7aXgKGL9Hx2M/GRXVe/EO6DGr6sU6KccJ59wYs97CCauYQ=
X-Gm-Gg: AZFdTZcvisUPUsFyrze8zUkb/wutvV1Q1n++T68NAne5DmZe3cOQm/ZS9zmE+fSeHQx
	AxkDqkLqc2SeLjZlsbbI8aHV0IfQjUqZo12OSM1iccc5Nu04AsrXK1fVRv2riKqPqW/h2Vw8f28
	11pcM042fhp1t7jyH0AR5/lzEKnUC9EWAcee8a/mZZUzbJKKgN6uEYceplqY7A7ZpglZOPnDFrL
	wETrxYmr3cd0AjMxyIwuZDPQ2RlC+9KPKl7+bu3yrEuG1zK0+grCC++WzCHJi9DSkmnPC0EH8aT
	J/Q/e45HgIjDxCijPsr2VhMVm+97d1dFZWoHvgayn3aOpjydjcQZoSm+L31mjEBR3J/iQJH96o4
	bXdzOxIyctoiQwfN9H7oXLIDKxyr6A4M3M+7UfgiuVuHBkxn1Th5KJDglA2p/oXo8rda/B9rr0s
	1GWCfAmOKhGTWcqtofW4iGmEE0Dbzs5SZql7ULCUJ8PQHpzpEBabu6uH0+D1m7oUh0w5CY1y7hR
	bwf05TB4XPBPuYmE622YrVTeA4STT53iX9YvWv7iA4D9aG19Hl6lNkm82C5SsZ9do+7MSBToBwo
	f67UA6rQNjDIpa01JUbOAstIlZ87KmmqOmuqLbTHkVj+HsKaWUN9QmaOe41QxyLZKcPjQ/VFRql
	icXCJjoRe7LEldhf/U/HQEw5GqYWKYVtAW82bWrKNwy5v2vwk9IfhuU2l3FCwHrC/fkgY+TLW16
	2INA==
X-Received: by 2002:a05:6123:4c:b0:5f0:3a4c:dc25 with SMTP id 71dfb90a1353d-5f03a4cec51mr3869075e0c.20.1796673269676;
        Mon, 07 Dec 2026 11:54:29 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f03fbbaf79sm1352057e0c.7.2026.12.07.11.54.29
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:54:29 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 4/5] unit: Remove test-asha-conn
Date: Mon,  7 Dec 2026 14:54:16 -0500
Message-ID: <20261207195417.2245741-4-luiz.dentz@gmail.com>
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

The ASHA plugin no longer tracks connection events itself, leaving only
trivial glue that does not justify mocking the whole plugin. Interval
notifications remain covered by test-asha-interval.

Assisted-by: OpenCode:claude-opus-5.5
---
 .gitignore            |   1 -
 Makefile.am           |  11 -
 unit/test-asha-conn.c | 579 ------------------------------------------
 unit/test-asha-conn.h |  11 -
 4 files changed, 602 deletions(-)
 delete mode 100644 unit/test-asha-conn.c
 delete mode 100644 unit/test-asha-conn.h

diff --git a/.gitignore b/.gitignore
index 21b3bbe3512f..cc2f1363ae10 100644
--- a/.gitignore
+++ b/.gitignore
@@ -99,7 +99,6 @@ unit/test-tester
 unit/test-mainloop
 unit/test-ringbuf
 unit/test-queue
-unit/test-asha-conn
 unit/test-asha-interval
 unit/test-util
 unit/test-eir
diff --git a/Makefile.am b/Makefile.am
index b92105fb5aa3..7eea663a5343 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -718,17 +718,6 @@ unit_test_asha_interval_SOURCES = unit/test-asha-interval.c
 unit_test_asha_interval_LDADD = src/libshared-glib.la \
 	lib/libbluetooth-internal.la $(GLIB_LIBS)
 
-unit_tests += unit/test-asha-conn
-
-unit_test_asha_conn_SOURCES = unit/test-asha-conn.c unit/test-asha-conn.h
-unit_test_asha_conn_CFLAGS = $(AM_CFLAGS) -DBLUETOOTH_PLUGIN_BUILTIN \
-	-ffunction-sections -fdata-sections
-unit_test_asha_conn_LDADD = src/libshared-glib.la \
-	lib/libbluetooth-internal.la $(GLIB_LIBS) $(DBUS_LIBS)
-unit_test_asha_conn_LDFLAGS = -Wl,--gc-sections \
-	-Wl,--wrap=socket -Wl,--wrap=bind -Wl,--wrap=setsockopt \
-	-Wl,--wrap=getsockopt
-
 unit_tests += unit/test-gdbus-client
 
 unit_test_gdbus_client_SOURCES = unit/test-gdbus-client.c
diff --git a/unit/test-asha-conn.c b/unit/test-asha-conn.c
deleted file mode 100644
index efdac837bae4..000000000000
--- a/unit/test-asha-conn.c
+++ /dev/null
@@ -1,579 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-#define _GNU_SOURCE
-#include <assert.h>
-#include <fcntl.h>
-#include <stdarg.h>
-#include "test-asha-conn.h"
-
-/* Internal calls can be resolved before GNU ld --wrap when LTO is enabled. */
-#define bt_gatt_client_get_att test_get_att
-#define bt_att_get_fd test_att_fd
-#define bt_asha_set_connection_interval test_set_interval
-#define bt_asha_start test_start
-#define bt_io_get test_io_get
-#include "profiles/audio/asha.c"
-#undef bt_gatt_client_get_att
-#undef bt_att_get_fd
-#undef bt_asha_set_connection_interval
-#undef bt_asha_start
-#undef bt_io_get
-#include "bluetooth/hci.h"
-#include "src/shared/tester.h"
-
-/* Sanitizers retain the plugin's globals, including unused daemon callbacks. */
-int btd_profile_register(struct btd_profile *profile)
-{
-	assert(false);
-}
-
-void btd_profile_unregister(struct btd_profile *profile)
-{
-	assert(false);
-}
-
-const char *device_get_path(const struct btd_device *device)
-{
-	assert(false);
-}
-
-const bdaddr_t *device_get_address(struct btd_device *device)
-{
-	assert(false);
-}
-
-const bdaddr_t *btd_adapter_get_address(struct btd_adapter *adapter)
-{
-	assert(false);
-}
-
-void btd_device_set_conn_param(struct btd_device *device,
-				uint16_t min_interval, uint16_t max_interval,
-					uint16_t latency, uint16_t timeout)
-{
-	assert(false);
-}
-
-struct gatt_db *btd_device_get_gatt_db(struct btd_device *device)
-{
-	assert(false);
-}
-
-struct bt_gatt_client *btd_device_get_gatt_client(struct btd_device *device)
-{
-	assert(false);
-}
-
-struct btd_device *btd_service_get_device(const struct btd_service *service)
-{
-	assert(false);
-}
-
-void *btd_service_get_user_data(const struct btd_service *service)
-{
-	assert(false);
-}
-
-void btd_service_set_user_data(struct btd_service *service, void *user_data)
-{
-	assert(false);
-}
-
-void btd_service_connecting_complete(struct btd_service *service, int err)
-{
-	assert(false);
-}
-
-void btd_service_disconnecting_complete(struct btd_service *service, int err)
-{
-	assert(false);
-}
-
-DBusConnection *btd_get_dbus_connection(void)
-{
-	assert(false);
-}
-
-gboolean g_dbus_register_interface(DBusConnection *connection,
-				const char *path, const char *name,
-				const GDBusMethodTable *methods,
-				const GDBusSignalTable *signals,
-				const GDBusPropertyTable *properties,
-				void *user_data, GDBusDestroyFunction destroy)
-{
-	assert(false);
-}
-
-gboolean g_dbus_unregister_interface(DBusConnection *connection,
-					const char *path, const char *name)
-{
-	assert(false);
-}
-
-const struct media_endpoint *media_endpoint_get_asha(void)
-{
-	assert(false);
-}
-
-struct media_transport *media_transport_create(struct btd_device *device,
-				const char *remote_endpoint,
-				uint8_t *configuration, size_t size,
-				void *data, void *stream)
-{
-	assert(false);
-}
-
-void media_transport_destroy(struct media_transport *transport)
-{
-	assert(false);
-}
-
-const char *media_transport_get_path(struct media_transport *transport)
-{
-	assert(false);
-}
-
-GIOChannel *bt_io_connect(BtIOConnect connect, gpointer user_data,
-				GDestroyNotify destroy, GError **gerr,
-							BtIOOption opt1, ...)
-{
-	assert(false);
-}
-
-static int peer_fd[2];
-static int observer_fd[2];
-static int pending_peer;
-static unsigned int writes;
-static uint16_t last_interval;
-static struct bt_asha *last_asha;
-static bool socket_ready = true;
-static bool fail_socket;
-static int att_fd = 100;
-static unsigned int handle_reads;
-static socklen_t conninfo_length = sizeof(struct l2cap_conninfo);
-static uint16_t att_handle = 16;
-
-int __wrap_socket(int domain, int type, int protocol)
-{
-	int fds[2];
-
-	assert(domain == PF_BLUETOOTH);
-	assert(protocol == BTPROTO_HCI);
-
-	if (fail_socket)
-		return -1;
-
-	assert(!socketpair(AF_UNIX, SOCK_SEQPACKET | SOCK_NONBLOCK, 0, fds));
-	pending_peer = fds[1];
-	return fds[0];
-}
-
-int __wrap_bind(int fd, const struct sockaddr *addr, socklen_t length)
-{
-	const struct sockaddr_hci *hci = (void *) addr;
-
-	/* Ignore tester's optional logging channel. */
-	if (hci->hci_dev == HCI_DEV_NONE) {
-		close(pending_peer);
-		return -1;
-	}
-
-	assert(hci->hci_dev < 2);
-	peer_fd[hci->hci_dev] = pending_peer;
-	observer_fd[hci->hci_dev] = fd;
-	return 0;
-}
-
-int __wrap_setsockopt(int fd, int level, int opt, const void *value,
-							socklen_t length)
-{
-	if (level == SOL_HCI)
-		return 0;
-
-	return __real_setsockopt(fd, level, opt, value, length);
-}
-
-int __wrap_getsockopt(int fd, int level, int opt, void *value,
-							socklen_t *length)
-{
-	struct l2cap_conninfo *info = value;
-
-	assert(level == SOL_L2CAP && opt == L2CAP_CONNINFO);
-	handle_reads++;
-
-	if (!socket_ready)
-		return -1;
-
-	assert(*length == sizeof(*info));
-	info->hci_handle = att_handle;
-	*length = conninfo_length;
-	return 0;
-}
-
-struct bt_att *test_get_att(struct bt_gatt_client *client)
-{
-	return (void *) client;
-}
-
-int test_att_fd(struct bt_att *att)
-{
-	return att_fd;
-}
-
-struct btd_adapter *device_get_adapter(struct btd_device *device)
-{
-	return (void *) device;
-}
-
-uint16_t btd_adapter_get_index(struct btd_adapter *adapter)
-{
-	return PTR_TO_UINT(adapter) - 1;
-}
-
-void btd_debug(uint16_t index, const char *format, ...)
-{
-}
-
-void btd_error(uint16_t index, const char *format, ...)
-{
-}
-
-bool test_set_interval(struct bt_asha *asha,
-							uint16_t interval)
-{
-	writes++;
-	last_asha = asha;
-	last_interval = interval;
-	return true;
-}
-
-unsigned int test_start(struct bt_asha *asha, bt_asha_cb_t cb,
-							void *user_data)
-{
-	assert(writes == 1 && last_asha == asha && last_interval == 24);
-	asha->state = ASHA_STARTING;
-	return 0;
-}
-
-gboolean test_io_get(GIOChannel *io, GError **err, BtIOOption opt1, ...)
-{
-	return TRUE;
-}
-
-static void event(unsigned int adapter, uint8_t subevent, const void *value,
-							uint8_t length)
-{
-	uint8_t packet[260] = { BT_H4_EVT_PKT, BT_HCI_EVT_LE_META_EVENT,
-						length + 1, subevent };
-
-	memcpy(packet + 4, value, length);
-	assert(write(peer_fd[adapter], packet, length + 4) == length + 4);
-
-	while (g_main_context_iteration(NULL, FALSE))
-		;
-}
-
-static void test_connection(const void *user_data)
-{
-	struct bt_asha asha = { .acp_handle = 0x79 };
-	struct bt_asha other = { .acp_handle = 0x79 };
-	struct bt_asha_device dev = { .asha = &asha, .device = (void *) 1 };
-	struct bt_asha_device dev2 = { .asha = &other, .device = (void *) 2 };
-	struct connect_data conn = { .asha_dev = &dev };
-	GIOChannel *io;
-	int io_fds[2];
-	struct asha_adapter *adapter;
-	unsigned int before;
-	struct bt_hci_evt_le_conn_complete complete = {
-		.handle = cpu_to_le16(16), .interval = cpu_to_le16(24),
-	};
-	struct bt_hci_evt_le_enhanced_conn_complete enhanced = {
-		.handle = cpu_to_le16(16), .interval = cpu_to_le16(32),
-	};
-	struct bt_hci_evt_le_conn_update_complete update = {
-		.handle = cpu_to_le16(16), .interval = cpu_to_le16(40),
-	};
-	struct bt_hci_evt_disconnect_complete disconnect = {
-		.handle = cpu_to_le16(16),
-	};
-	uint8_t packet[7] = { BT_H4_EVT_PKT, BT_HCI_EVT_DISCONNECT_COMPLETE,
-							sizeof(disconnect) };
-
-	assert(!pipe(io_fds));
-	io = g_io_channel_unix_new(io_fds[0]);
-	assert(!asha_adapter_probe(NULL, (void *) 1));
-	assert(!asha_adapter_probe(NULL, (void *) 2));
-	asha_streams = queue_new();
-	queue_push_tail(asha_streams, &dev);
-	queue_push_tail(asha_streams, &dev2);
-	writes = 0;
-	asha_send_interval(&dev);
-	assert(writes == 0);
-
-	/* Cache the initial event before GATT discovery/CoC. */
-	event(0, BT_HCI_EVT_LE_CONN_COMPLETE, &complete, sizeof(complete));
-	assert(writes == 0);
-	asha.client = (void *) 1;
-	connect_cb(io, NULL, &conn);
-	assert(writes == 1 && last_interval == 24);
-
-	/* Identical handles on different controllers are separate links. */
-	event(1, BT_HCI_EVT_LE_ENHANCED_CONN_COMPLETE, &enhanced,
-							sizeof(enhanced));
-	before = handle_reads;
-	event(0, BT_HCI_EVT_LE_CONN_UPDATE_COMPLETE, &update, sizeof(update));
-	assert(handle_reads == before + 1);
-	assert(writes == 2 && last_asha == &asha && last_interval == 40);
-	other.state = ASHA_STOPPED;
-	other.client = (void *) 2;
-	event(1, BT_HCI_EVT_LE_CONN_UPDATE_COMPLETE, &update, sizeof(update));
-	assert(writes == 3 && last_asha == &other);
-
-	/* Failed/malformed updates leave the last successful value intact. */
-	update.status = 1;
-	event(0, BT_HCI_EVT_LE_CONN_UPDATE_COMPLETE, &update, sizeof(update));
-	update.status = 0;
-	event(0, BT_HCI_EVT_LE_CONN_UPDATE_COMPLETE, &update,
-							sizeof(update) - 1);
-	update.handle = cpu_to_le16(ASHA_NUM_HANDLES);
-	event(0, BT_HCI_EVT_LE_CONN_UPDATE_COMPLETE, &update, sizeof(update));
-	assert(writes == 3);
-	asha_send_interval(&dev);
-	assert(writes == 4 && last_interval == 40);
-
-	/* Closed ATT sockets cannot be associated with a cached handle. */
-	socket_ready = false;
-	asha_send_interval(&dev);
-	assert(writes == 4);
-	socket_ready = true;
-
-	memcpy(packet + 3, &disconnect, sizeof(disconnect));
-	assert(write(peer_fd[0], packet, sizeof(packet)) == sizeof(packet));
-
-	while (g_main_context_iteration(NULL, FALSE))
-		;
-
-	asha_send_interval(&dev);
-	assert(writes == 4);
-	asha_send_interval(&dev2);
-	assert(writes == 5 && last_interval == 40);
-
-	/* Reused handle gets the new connection's value, never the old one. */
-	complete.interval = cpu_to_le16(16);
-	asha.client = NULL;
-	event(0, BT_HCI_EVT_LE_CONN_COMPLETE, &complete, sizeof(complete));
-	asha.client = (void *) 1;
-	asha_send_interval(&dev);
-	assert(writes == 6 && last_interval == 16);
-
-	adapter = queue_find(asha_adapters, match_adapter, (void *) 1);
-	assert(adapter->intervals[16] == 16);
-	queue_remove(asha_streams, &dev);
-	update.handle = cpu_to_le16(16);
-	event(0, BT_HCI_EVT_LE_CONN_UPDATE_COMPLETE, &update, sizeof(update));
-	assert(writes == 6);
-	asha_adapter_remove(NULL, (void *) 1);
-	asha_adapter_remove(NULL, (void *) 2);
-	assert(!asha_adapters);
-	queue_destroy(asha_streams, NULL);
-	asha_streams = NULL;
-	close(peer_fd[0]);
-	close(peer_fd[1]);
-	g_io_channel_unref(io);
-	close(io_fds[0]);
-	close(io_fds[1]);
-	dev.io = NULL;
-
-	fail_socket = true;
-	assert(asha_adapter_probe(NULL, (void *) 1) == -EIO);
-	assert(!asha_adapters);
-	fail_socket = false;
-	tester_test_passed();
-}
-
-static void test_handle_bounds(const void *user_data)
-{
-	const uint16_t handles[] = { 0, ASHA_NUM_HANDLES - 1,
-					ASHA_NUM_HANDLES, UINT16_MAX };
-	struct bt_asha asha = { .client = (void *) 1, .acp_handle = 0x79 };
-	struct bt_asha_device dev = { .asha = &asha, .device = (void *) 1 };
-	struct bt_hci_evt_le_conn_complete complete = {
-		.interval = cpu_to_le16(24),
-	};
-	struct bt_hci_evt_le_enhanced_conn_complete enhanced = {
-		.interval = cpu_to_le16(32),
-	};
-	struct bt_hci_evt_disconnect_complete disconnect = { 0 };
-	unsigned int i;
-
-	assert(!asha_adapter_probe(NULL, (void *) 1));
-	asha_streams = queue_new();
-	queue_push_tail(asha_streams, &dev);
-
-	for (i = 0; i < ARRAY_SIZE(handles); i++) {
-		att_handle = handles[i];
-		complete.handle = cpu_to_le16(att_handle);
-		enhanced.handle = complete.handle;
-		disconnect.handle = complete.handle;
-		writes = 0;
-		event(0, BT_HCI_EVT_LE_CONN_COMPLETE, &complete,
-							sizeof(complete));
-		event(0, BT_HCI_EVT_LE_ENHANCED_CONN_COMPLETE, &enhanced,
-							sizeof(enhanced));
-
-		if (att_handle >= ASHA_NUM_HANDLES) {
-			asha_send_interval(&dev);
-			assert(writes == 0);
-			continue;
-		}
-
-		assert(writes == 2 && last_interval == 32);
-		complete.status = 1;
-		enhanced.status = 1;
-		event(0, BT_HCI_EVT_LE_CONN_COMPLETE, &complete,
-							sizeof(complete));
-		event(0, BT_HCI_EVT_LE_ENHANCED_CONN_COMPLETE, &enhanced,
-							sizeof(enhanced));
-		complete.status = 0;
-		enhanced.status = 0;
-		event(0, BT_HCI_EVT_LE_CONN_COMPLETE, &complete,
-							sizeof(complete) - 1);
-		event(0, BT_HCI_EVT_LE_ENHANCED_CONN_COMPLETE, &enhanced,
-							sizeof(enhanced) - 1);
-		asha_send_interval(&dev);
-		assert(writes == 3 && last_interval == 32);
-		disconnect.status = 1;
-		asha_disconn_complete(&disconnect, sizeof(disconnect),
-			queue_find(asha_adapters, match_adapter, (void *) 1));
-		asha_send_interval(&dev);
-		assert(writes == 4 && last_interval == 32);
-	}
-
-	att_handle = 16;
-	queue_destroy(asha_streams, NULL);
-	asha_streams = NULL;
-	asha_adapter_remove(NULL, (void *) 1);
-	close(peer_fd[0]);
-	tester_test_passed();
-}
-
-static void test_late_connection(const void *user_data)
-{
-	struct bt_asha asha = { .client = (void *) 1, .acp_handle = 0x79,
-							.state = ASHA_STARTED };
-	struct bt_asha_device dev = { .asha = &asha, .device = (void *) 1 };
-	struct bt_hci_evt_le_conn_complete complete = {
-		.handle = cpu_to_le16(16), .interval = cpu_to_le16(24),
-	};
-	struct bt_hci_evt_le_enhanced_conn_complete enhanced = {
-		.handle = cpu_to_le16(16), .interval = cpu_to_le16(32),
-	};
-
-	writes = 0;
-	assert(!asha_adapter_probe(NULL, (void *) 1));
-	asha_streams = queue_new();
-	queue_push_tail(asha_streams, &dev);
-	asha_send_interval(&dev);
-	assert(writes == 0);
-
-	/* The raw socket can dispatch the initial event after GATT/START. */
-	event(0, BT_HCI_EVT_LE_CONN_COMPLETE, &complete, sizeof(complete));
-	assert(writes == 1 && last_interval == 24);
-	event(0, BT_HCI_EVT_LE_ENHANCED_CONN_COMPLETE, &enhanced,
-							sizeof(enhanced));
-	assert(writes == 2 && last_interval == 32);
-
-	queue_destroy(asha_streams, NULL);
-	asha_streams = NULL;
-	asha_adapter_remove(NULL, (void *) 1);
-	close(peer_fd[0]);
-	tester_test_passed();
-}
-
-static void test_observer_lifecycle(const void *user_data)
-{
-	struct bt_asha asha = { .acp_handle = 0x79 };
-	struct bt_asha_device dev = { .asha = &asha, .device = (void *) 1 };
-	struct bt_hci_evt_le_conn_complete complete = {
-		.handle = cpu_to_le16(16), .interval = cpu_to_le16(24),
-	};
-	struct bt_hci_evt_le_conn_update_complete update = {
-		.handle = cpu_to_le16(16), .interval = cpu_to_le16(32),
-	};
-	uint8_t pending[] = { BT_H4_EVT_PKT, BT_HCI_EVT_LE_META_EVENT,
-				sizeof(update) + 1,
-				BT_HCI_EVT_LE_CONN_UPDATE_COMPLETE };
-	uint8_t packet[sizeof(pending) + sizeof(update)];
-	uint8_t byte;
-
-	writes = 0;
-	assert(!asha_adapter_probe(NULL, (void *) 1));
-	asha_streams = queue_new();
-	queue_push_tail(asha_streams, &dev);
-	event(0, BT_HCI_EVT_LE_CONN_COMPLETE, &complete, sizeof(complete));
-	asha.client = (void *) 1;
-	asha_send_interval(&dev);
-	assert(writes == 1 && last_interval == 24);
-
-	/* Failed/truncated events cannot replace a successful interval. */
-	complete.status = 1;
-	complete.interval = cpu_to_le16(40);
-	event(0, BT_HCI_EVT_LE_CONN_COMPLETE, &complete, sizeof(complete));
-	complete.status = 0;
-	event(0, BT_HCI_EVT_LE_CONN_COMPLETE, &complete, sizeof(complete) - 1);
-	asha_send_interval(&dev);
-	assert(writes == 2 && last_interval == 24);
-
-	conninfo_length--;
-	asha_send_interval(&dev);
-	conninfo_length += 2;
-	asha_send_interval(&dev);
-	conninfo_length--;
-	att_fd = -1;
-	asha_send_interval(&dev);
-	att_fd = 100;
-	assert(writes == 2);
-
-	/* The passive observer must never transmit controller commands. */
-	assert(read(peer_fd[0], &byte, 1) == -1);
-	assert(errno == EAGAIN);
-	asha_adapter_remove(NULL, (void *) 1);
-	assert(fcntl(observer_fd[0], F_GETFD) == -1 && errno == EBADF);
-	close(peer_fd[0]);
-	assert(!asha_adapter_probe(NULL, (void *) 1));
-
-	/* After restart, existing links stay unknown until a new update. */
-	asha_send_interval(&dev);
-	assert(writes == 2);
-	event(0, BT_HCI_EVT_LE_CONN_UPDATE_COMPLETE, &update, sizeof(update));
-	assert(writes == 3 && last_interval == 32);
-
-	/* Drop queued callbacks when their adapter and device are removed. */
-	memcpy(packet, pending, sizeof(pending));
-	memcpy(packet + sizeof(pending), &update, sizeof(update));
-	assert(write(peer_fd[0], packet, sizeof(packet)) == sizeof(packet));
-	queue_remove(asha_streams, &dev);
-	asha_adapter_remove(NULL, (void *) 1);
-
-	while (g_main_context_iteration(NULL, FALSE))
-		;
-
-	assert(writes == 3 && !asha_adapters);
-	assert(fcntl(observer_fd[0], F_GETFD) == -1 && errno == EBADF);
-	close(peer_fd[0]);
-	queue_destroy(asha_streams, NULL);
-	asha_streams = NULL;
-	tester_test_passed();
-}
-
-int main(int argc, char *argv[])
-{
-	tester_init(&argc, &argv);
-	tester_add("ASHA/interval/HCI", NULL, NULL, test_connection, NULL);
-	tester_add("ASHA/interval/handle-bounds", NULL, NULL,
-						test_handle_bounds, NULL);
-	tester_add("ASHA/interval/late-connection", NULL, NULL,
-						test_late_connection, NULL);
-	tester_add("ASHA/interval/observer-lifecycle", NULL, NULL,
-						test_observer_lifecycle, NULL);
-	return tester_run();
-}
diff --git a/unit/test-asha-conn.h b/unit/test-asha-conn.h
deleted file mode 100644
index 5e88aed490ce..000000000000
--- a/unit/test-asha-conn.h
+++ /dev/null
@@ -1,11 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-or-later */
-#include <sys/socket.h>
-
-int __wrap_socket(int domain, int type, int protocol);
-int __wrap_bind(int fd, const struct sockaddr *addr, socklen_t length);
-int __wrap_setsockopt(int fd, int level, int opt, const void *value,
-							socklen_t length);
-int __wrap_getsockopt(int fd, int level, int opt, void *value,
-							socklen_t *length);
-int __real_setsockopt(int fd, int level, int opt, const void *value,
-							socklen_t length);
-- 
2.56.1

