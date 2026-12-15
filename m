Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319744;
	b=tFy5L3taGd+4smYi233ERkiirTW6M80+GkRg6bbPh0x2HUYVUi3Wca9SyQ3CxaduGWVd
	 xTATiA153mqw8GCG/PVzuTi8749br1GkuepGvOz+ulyaQ2XHr0lX/sP9oB5bb3HevSs4x
	 leMzi1J+lm68w1L4s0UHTPFP65bGiHRA1GVH+W83l5JY1z5R+y1Tq5VTYc6TCGcLGZa9z
	 tokXD5j4hx9OQEYX8xGdk07z91A5n17aAgTXoadcqH2vcYqBgx09U3jceNcJ10py66H/U
	 ANR5KzGE+a2sjG4DxQRi61jxCkvohIy+l+1y2xtaoQcSLQSPzZe3B1zolf9+4QhEYiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319744;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aMLnHq5dbUSeyMdf6ss6i2jFKeRhDq68MWySFXEsMY0=;
	b=XHV+T5t4x58eBZLbhjUNxyNyCCkVKMCCwh/AjVEJdUc88qm1mRZdHgYdsJMFu1YlxYqM
	 5iazDz09430o0BNB5o2gJf9ZIhLvRzJh2qGWyCC3igI4MsSIrv+QNSBW+EV4x13TpW7NU
	 Ocw31F+cWrZbEDbThIGyQlFK85IPTQSiGSn/Kc/Exq02PzFYEi8BsSHDQBP0yBx9oEG/V
	 6uvIFLesXxPJQZ40PkTjKfOLoSmC/Btpx0uypDy+ivREvcPIv8edBaoNpVmrZXL5J6LjM
	 rNn+DUS3D2A0qHNJtFlrz3HHLoIBvwuBlksbLgxnWPHDZ2oiClK1v5nP/cOW34Q8ASg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KEdxXU2+;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF2B606A327
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 07:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF2B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KEdxXU2+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797319742;
	bh=6WBl7uHTqzt/P+uCeu16opKqTb/VeSiMZ3gbJqGM5lc=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=KEdxXU2+8FmS21pJ3vFMYYo9XGw73GlKHXrD9Pj1Px/SAbECji/FQBemU9i7ySwxG
	 zeQeALm7DG6xJyhnW89BPLpwGxxlY4kcHKKuEsmZqTl8qGyvBxKZmru+NEEpaB80ec
	 PDkFD7yEzk8kHXT2ynwsSjNmOCyRoSn3RiTmZp5Du+eV2H0SZFoUHUrSwi6LgRwymf
	 Or8zaxyLu1pgtxFALbDqHygIAOYzKuNDzi7ofes9+4fIgDzZqKZJRbWpiHK19lByX6
	 k/fa9Cr/OtJXHxbFxSlIboZqJqWE40whB5ak5B7+1zmMo5vWZ2BuAbgkifc5gFwRxs
	 4crURk3JXgn8Q==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1139417E1090
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:29:02 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v8 4/5] device: Reset Security Level and Encryption Type on disconnect
Date: Tue, 15 Dec 2026 08:28:48 +0100
Message-ID: <20261215072849.2932468-5-frederic.danis@collabora.com>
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

SecurityLevel and EncryptionType are retained across disconnects, so
replaying them for a later unsecured reconnect could report the
previous connection's security state. Reset both to zero, with a
PropertiesChanged notification, once the last bearer disconnects.

Assisted-by: Claude:claude-sonnet-5
---
v5->v6: New in v6.

 src/device.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/src/device.c b/src/device.c
index 9b4ea62b6..b67830902 100644
--- a/src/device.c
+++ b/src/device.c
@@ -4166,6 +4166,24 @@ void device_remove_connection(struct btd_device *device, uint8_t bdaddr_type,
 	if (device->bredr_state.connected || device->le_state.connected)
 		return;
 
+	/* Security level and encryption type are only meaningful for the
+	 * current connection: reset them once both bearers are disconnected
+	 * so a later reconnect doesn't report a stale value.
+	 */
+	if (device->sec_level) {
+		device->sec_level = 0;
+		g_dbus_emit_property_changed(dbus_conn, device->path,
+						DEVICE_INTERFACE,
+						"SecurityLevel");
+	}
+
+	if (device->enc_type) {
+		device->enc_type = 0;
+		g_dbus_emit_property_changed(dbus_conn, device->path,
+						DEVICE_INTERFACE,
+						"EncryptionType");
+	}
+
 	device_update_last_seen(device, bdaddr_type, true);
 
 	g_slist_free_full(device->eir_uuids, g_free);
-- 
2.43.0

