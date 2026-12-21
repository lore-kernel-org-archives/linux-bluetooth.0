Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870110;
	b=tm9+RGqKrMQku97izR3DnYv93H38kESYthIlvjNaQZbPPkvnTCo7kEj/hSsOWd13txtL
	 TRBPjRaKuqZ+crzZoytXpvY7uMf+A3x/QyWL20MnRyzfJ+lIW5k+rSn5zvXK9jHwMx9Fz
	 vEkO+ye4NIHhZxA2DD/lgppoWv20oBdbyW6KmmHVZVzxp/kfYPvoOnDmNEB/NnIBHt8aN
	 y+j+/CHe27UnmrclFLKjYs0m5ocoQZ7s1nwO5gAufckoacrO84cJSzsZlhJ9egqNmVknu
	 r9isCeJupU7MOQl+fZLuDwlV8WS95THzAzoo9xY8+ZPirhfNtDgjqXR7Yew2NNnxSTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870110;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=k9zSLbqPwbnoMnDMnjiX3lAjXTfWXiTaWXp1j3WQqkM=;
	b=oWiCt/7eTkjF/Q1D5dqx/bU/qnbM3L4vy38I5AiUj/ua+huERS3X96w2Q/3T44CKW/Pf
	 M1F4qrExFc7zZg+9mDU7vRPQbNVZDWbH6wrY8jpHykKtVNl389jzErxYRvSoL1Obr2O/i
	 lOnexFuTS87pJEEr9k0RDSCX+QnqAywCkvu0htute34/xUnUoCGocvuYbf5CmTP6NLQOP
	 BcBdqdVkgrxWsAFX0ndWZbS/cw/dKZFl81TdhqX8Ox8hEGo5Guqq5HzB7IJxRSNQ3DvCm
	 vgsDeTVU7TdnTmBMnsp8NswEzgGnWf4dbuwGrxGXJAzelxhzK/9vA7Re3cZqXBSazfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=bgNJpVMO;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00B5606A681
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 16:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F00B5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=bgNJpVMO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797870108;
	bh=Lo0aKE/317DiN3hIfLnoF3zt5QAZHBPDxGFWGiCpyeY=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=bgNJpVMOXq7irXEPNVH2ZHdvfQpSyucVd6MSN/g5du5sYZQ/6f26Hxk2dA4cnrSRZ
	 mORMEZlrrwMMCk9+t7uMJBxmlO7p/YWHLTBBgS7tcbq7L9OPnxuFeGpcNlb0etS8+9
	 jtXkSRU+lVCFNCMzZ5Rf8cQQCy/jbODgVMXc1A7pnLCTr/Faa5PIiu91h8NlTYT06d
	 UwyD9iMbvmFuWamaH7kkmoiyCRt4HXDSEifToBPngtWsCFWbDQ94P0GGL7U3JzqsL1
	 wpiZwq4AKHkb+QXt8E7PaofIJPwRxlSeCkeQxAxBGAEUZ6P7a6hEmKHpwAX0z6KSl7
	 DyGXUO64saitQ==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7049B17E06BF
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 17:21:48 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v9 3/5] client/btpclient: Add BTP_EV_GAP_SEC_LEVEL_CHANGED support
Date: Mon, 21 Dec 2026 17:21:39 +0100
Message-ID: <20261221162142.1373440-4-frederic.danis@collabora.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221162142.1373440-1-frederic.danis@collabora.com>
References: <20261221162142.1373440-1-frederic.danis@collabora.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

When supported, send BTP_EV_GAP_SEC_LEVEL_CHANGED from org.bluez.Device1
SecurityLevel property changes, mapped to the matching BTP level, and
skip levels with no BTP equivalent.
Postponed this BTP event after device services has been retrieved to be
in sync with auto-pts expectation.

SecurityLevel's BT_SECURITY_MEDIUM only indicates encryption is
desired, not that it is active: also check EncryptionType before
reporting this level as encrypted, and refresh the BTP event on
EncryptionType changes too.

Replay the cached security level when GAP registers, or a device
proxy is added, for a device that is already connected and resolved,
so its security state isn't missed.

This reduces connection time for the BAP tests.
---
v2->v3: Only read and report SecurityLevel when ServicesResolved becomes
  true: device_remove_connection() clears ServicesResolved without
  clearing the cached sec_level, so the ServicesResolved handler was
  emitting a stale security-level-changed event when an encrypted peer
  disconnected.

v3->v4: Fetch the device's Address/AddressType D-Bus properties instead
  of reading the btp_device struct fields directly, consistent with the
  other event builders in this file (btp_gap_device_connection_ev(),
  btp_identity_resolved_ev()).

v4->v5: BT_SECURITY_MEDIUM only means encryption is desired, not that
  it is active: now also check EncryptionType before reporting this
  level, and refresh the event on EncryptionType changes too. Replay
  the cached security level in btp_gap_device_found_ev() for devices
  that are already connected and resolved when GAP registers or the
  proxy is added, so their security state isn't missed. Moved
  btp_security_level_changed_ev() before its only caller,
  btp_gap_device_found_ev(), to drop its forward declaration.

v6->v7: Use Core Specification numbering for security levels.

v7->v8: Report BTP_GAP_SEC_LEVEL_NO_SECURITY for BT_SECURITY_MEDIUM
  when EncryptionType is still 0, instead of skipping the event, so an
  unencrypted connection isn't left unreported while encryption is
  only desired but not yet active.

v8->v9: Gate SecurityLevel/EncryptionType events on a new per-device
  conn_ev_sent flag, set once BTP_EV_GAP_DEVICE_CONNECTED has actually
  been sent, instead of the live ServicesResolved property: on a
  dual-mode device, disconnecting one bearer clears ServicesResolved
  while the other bearer stays connected and already resolved, which
  was dropping security level updates for the rest of the session.

 client/btpclient/btpclient.h |  1 +
 client/btpclient/gap.c       | 83 +++++++++++++++++++++++++++++++++++-
 src/shared/btp.h             | 12 ++++++
 3 files changed, 95 insertions(+), 1 deletion(-)

diff --git a/client/btpclient/btpclient.h b/client/btpclient/btpclient.h
index 54f44ae9a..3586ce5a5 100644
--- a/client/btpclient/btpclient.h
+++ b/client/btpclient/btpclient.h
@@ -30,6 +30,7 @@ struct btp_device {
 	struct l_dbus_proxy *proxy;
 	uint8_t address_type;
 	bdaddr_t address;
+	bool conn_ev_sent;
 	struct l_queue *services;
 	struct l_queue *characteristics;
 	struct l_queue *descriptors;
diff --git a/client/btpclient/gap.c b/client/btpclient/gap.c
index 33a6c1693..ad8bd0a6a 100644
--- a/client/btpclient/gap.c
+++ b/client/btpclient/gap.c
@@ -2399,6 +2399,60 @@ failed:
 	btp_send_error(btp, BTP_GAP_SERVICE, index, status);
 }
 
+static void btp_security_level_changed_ev(struct l_dbus_proxy *proxy)
+{
+	struct btp_device *device = find_device_by_proxy(proxy);
+	struct btp_adapter *adapter = find_adapter_by_device(device);
+	const char *str_addr, *str_addr_type;
+	uint8_t level, enc_type;
+	struct btp_gap_sec_level_changed_ev ev;
+
+	if (!device || !adapter)
+		return;
+
+	if (!l_dbus_proxy_get_property(proxy, "SecurityLevel", "y", &level))
+		return;
+
+	if (!l_dbus_proxy_get_property(proxy, "Address", "s", &str_addr))
+		return;
+
+	if (!l_dbus_proxy_get_property(proxy, "AddressType", "s",
+								&str_addr_type))
+		return;
+
+	str2ba(str_addr, &ev.address);
+	ev.address_type = strcmp(str_addr_type, "public") ?
+				BTP_GAP_ADDR_RANDOM : BTP_GAP_ADDR_PUBLIC;
+	switch (level) {
+	case BT_SECURITY_LOW:
+		ev.sec_level = BTP_GAP_SEC_LEVEL_NO_SECURITY;
+		break;
+	case BT_SECURITY_MEDIUM:
+		/* Encryption is desired at this level, but may not be active.
+		 * Use the encryption type to determine the reported level.
+		 */
+		if (!l_dbus_proxy_get_property(proxy, "EncryptionType", "y",
+								&enc_type))
+			return;
+
+		ev.sec_level = enc_type ? BTP_GAP_SEC_LEVEL_UNAUTH_ENC :
+					BTP_GAP_SEC_LEVEL_NO_SECURITY;
+		break;
+	case BT_SECURITY_HIGH:
+		ev.sec_level = BTP_GAP_SEC_LEVEL_AUTH_ENC;
+		break;
+	case BT_SECURITY_FIPS:
+		ev.sec_level = BTP_GAP_SEC_LEVEL_AUTH_SC;
+		break;
+	default:
+		/* No security/encryption yet, no BTP level to report. */
+		return;
+	}
+
+	btp_send(btp, BTP_GAP_SERVICE, BTP_EV_GAP_SEC_LEVEL_CHANGED,
+					adapter->index, sizeof(ev), &ev);
+}
+
 static void btp_gap_device_found_ev(struct l_dbus_proxy *proxy)
 {
 	struct btp_device *device = find_device_by_proxy(proxy);
@@ -2518,6 +2572,14 @@ static void btp_gap_device_found_ev(struct l_dbus_proxy *proxy)
 
 		btp_send(btp, BTP_GAP_SERVICE, BTP_EV_GAP_DEVICE_CONNECTED,
 				adapter->index, sizeof(ev_conn), &ev_conn);
+
+		device->conn_ev_sent = true;
+
+		/* Replay the cached security level for devices that were
+		 * already connected and secured before GAP registered or
+		 * this proxy was added.
+		 */
+		btp_security_level_changed_ev(proxy);
 	}
 }
 
@@ -2553,9 +2615,13 @@ static void btp_gap_device_connection_ev(struct l_dbus_proxy *proxy,
 
 		btp_send(btp, BTP_GAP_SERVICE, BTP_EV_GAP_DEVICE_CONNECTED,
 					adapter->index, sizeof(ev), &ev);
+
+		device->conn_ev_sent = true;
 	} else {
 		struct btp_gap_device_disconnected_ev ev;
 
+		device->conn_ev_sent = false;
+
 		str2ba(str_addr, &ev.address);
 		ev.address_type = address_type;
 
@@ -2736,6 +2802,19 @@ void gap_property_changed(struct l_dbus_proxy *proxy, const char *name,
 			 */
 			if (!prop)
 				btp_gap_device_connection_ev(proxy, prop);
+		} else if (!strcmp(name, "SecurityLevel") ||
+					!strcmp(name, "EncryptionType")) {
+			struct btp_device *device = find_device_by_proxy(proxy);
+
+			/* Postpone security level changed events until the
+			 * BTP connected event has actually been sent: before
+			 * that, the test client doesn't know about this
+			 * device yet.
+			 */
+			if (!device || !device->conn_ev_sent)
+				return;
+
+			btp_security_level_changed_ev(proxy);
 		} else if (!strcmp(name, "AddressType")) {
 			/* Address property change came first along with address
 			 * type.
@@ -2747,8 +2826,10 @@ void gap_property_changed(struct l_dbus_proxy *proxy, const char *name,
 			if (!l_dbus_message_get_arguments(msg, "b", &prop))
 				return;
 
-			if (prop)
+			if (prop) {
 				btp_gap_device_connection_ev(proxy, prop);
+				btp_security_level_changed_ev(proxy);
+			}
 		}
 	}
 }
diff --git a/src/shared/btp.h b/src/shared/btp.h
index ee5d7bd21..c4c1caade 100644
--- a/src/shared/btp.h
+++ b/src/shared/btp.h
@@ -296,6 +296,18 @@ struct btp_gap_identity_resolved_ev {
 	bdaddr_t identity_address;
 } __packed;
 
+#define BTP_GAP_SEC_LEVEL_NO_SECURITY		0x01
+#define BTP_GAP_SEC_LEVEL_UNAUTH_ENC		0x02
+#define BTP_GAP_SEC_LEVEL_AUTH_ENC		0x03
+#define BTP_GAP_SEC_LEVEL_AUTH_SC		0x04
+
+#define BTP_EV_GAP_SEC_LEVEL_CHANGED		0x89
+struct btp_gap_sec_level_changed_ev {
+	uint8_t address_type;
+	bdaddr_t address;
+	uint8_t sec_level;
+} __packed;
+
 struct btp_gatt_service {
 	uint16_t start_handle;
 	uint16_t end_handle;
-- 
2.43.0

