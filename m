Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319744;
	b=EowGuo/xKhxBZecvx9erBc9RUoSqh4+bO3JW+8FUZxotEV8YIQ5MQ1l98TtR7SEnhDyF
	 OfebDWPsgbtUNjKrJlBygdNfXzSFmVwAR25/JGYrFWkIr3YXHIHQX+hVxsAE/j4CkHzNd
	 ci6vVyHb8Y/fo1u82WP1M806ns8NixfOEOpORij/mT+RYX0EkpSaA9YDmoxXZ3ioO1ZdX
	 n2SDMNNOkjZp+J3LGPwq7YgidwcuhG1e8erTH9Z0IJHCciy91XZhM55z07pwPdwMDz8tk
	 brjBNNZ5MORGv2VhrCzcanokqdNxAO8V5xl3/DUtOjP/6GjQWP6Wa+0MHkLu1udexdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319744;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JctZeV0rU3Zm6lKDbDXEoqrG4DmxZ7J99OL5IHrb+M0=;
	b=u2m9ZE7SHpIkxWnquYlewqty4ow1FUveGw8+sDWCqbHyprf2gGt1lItnvwfc08+KK2kF
	 sn4Uq6nwO4a22Z/CZgs2WgdQZMwKT9qa2/Dx+9UCgw3U8XPxNbXjzJntRN07hs70PWQ03
	 LyhKkFo0wPJHZcqrIuyCEVmQZUMao3JCxaheXNC4jkdAA8Q3QCuYAdWpTiTstsKxhVpb7
	 QqyAxWf4bY76R/gv8MGRsk3zA1AS7GjaRirybrORZ33wx5NCNOUHSbguRd+SGEwly5wic
	 hLSamkee83hPwYhaw3jGQA7FmBfTkUyPtvRL4sWl3SWsF5T9irFIKniT+vFeFbfd9Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CMaIUrVi;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 507D5606A326
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 07:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 507D5606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CMaIUrVi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797319741;
	bh=FDCSt+OGqPWO0aswzbPqW1WGTaMeGyOtGhWOG1p2Pfw=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=CMaIUrVia9oCjlb89YVtD9DVayvY+JBtgbohhtIa8oi2NSTpGYiiim/SdKp9+ZrXb
	 D6xs/7Xc//L1j5UHklv0ZHohQiEK0vTIhmaDatk6OPagji9NxSk/JD4UwetTFcMnL2
	 hB/C01DHEn5nbxe4ZNtdr5+v4AFe3mN88tUjZ7WN3TVymuIwRw/rnfyfz3yDTO644C
	 u8Qtshc7e8nk8MBICLBkahdNf0sfjPu5TmZdx+9P/GbQ37zfu3JO1KYrCNwIw8VdrY
	 956iNDblBYYq+nQBS295L3DfasDC4cAPJptbYWay1uwJHy63lBinNrdnBq9dkGaSab
	 Kdqr/g9k2xMPA==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C4F1417E108A
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:29:01 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v8 3/5] client/btpclient: Add BTP_EV_GAP_SEC_LEVEL_CHANGED support
Date: Tue, 15 Dec 2026 08:28:47 +0100
Message-ID: <20261215072849.2932468-4-frederic.danis@collabora.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215072849.2932468-1-frederic.danis@collabora.com>
References: <20261215072849.2932468-1-frederic.danis@collabora.com>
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

 client/btpclient/gap.c | 77 +++++++++++++++++++++++++++++++++++++++++-
 src/shared/btp.h       | 12 +++++++
 2 files changed, 88 insertions(+), 1 deletion(-)

diff --git a/client/btpclient/gap.c b/client/btpclient/gap.c
index 33a6c1693..f4bb99691 100644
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
@@ -2518,6 +2572,12 @@ static void btp_gap_device_found_ev(struct l_dbus_proxy *proxy)
 
 		btp_send(btp, BTP_GAP_SERVICE, BTP_EV_GAP_DEVICE_CONNECTED,
 				adapter->index, sizeof(ev_conn), &ev_conn);
+
+		/* Replay the cached security level for devices that were
+		 * already connected and secured before GAP registered or
+		 * this proxy was added.
+		 */
+		btp_security_level_changed_ev(proxy);
 	}
 }
 
@@ -2736,6 +2796,19 @@ void gap_property_changed(struct l_dbus_proxy *proxy, const char *name,
 			 */
 			if (!prop)
 				btp_gap_device_connection_ev(proxy, prop);
+		} else if (!strcmp(name, "SecurityLevel") ||
+					!strcmp(name, "EncryptionType")) {
+			bool resolved;
+
+			/* Postpone security level changed event after services
+			 * has been resolved.
+			 */
+			if (l_dbus_proxy_get_property(proxy,
+					"ServicesResolved", "b", &resolved) &&
+					!resolved)
+				return;
+
+			btp_security_level_changed_ev(proxy);
 		} else if (!strcmp(name, "AddressType")) {
 			/* Address property change came first along with address
 			 * type.
@@ -2747,8 +2820,10 @@ void gap_property_changed(struct l_dbus_proxy *proxy, const char *name,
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

