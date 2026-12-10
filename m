Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895045;
	b=OCryydPzubtCPFL0P3PpYnkBfa4wyIfPtyVVlr0s1jTBqHjltYsNu+LlX7cDNnyQoMEN
	 QseSBWQkuUM6lUVzf0b25U+8ZVo/6v8Cvnh9uKrOsLK13WW3OtHJHRNUN48MXnnt1Sc1T
	 mmhXu0+Nvzm1EOL84FPgAw9RfBUqfBUc8MqwDuX8PhZdr76ZIYMBZggYJ+PC/g8iJ7R7g
	 qKvufWZZAJrbu36cHeTrhf+ZWIj5zeF4PVpwvp77o3kF9CoUaHa2Ia9Skc6gBVe9HA0fG
	 YPgH7qRWBbGYCRjTITYivR9TpfzPYgFD1sdJyE6LRvm9Enp/q96ML1oZ4W2Uqs0uJuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895045;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=skWAxc5l1eXWo9TigJmHSnuc5Y/DuckVNx4eO68E2LI=;
	b=AATMWouYU2jDyZrMioDpSFCLOkSv+98GMv4lTgB+ba/J2jL2tUDzK4MTC5XB1h93sKW5
	 2/pFy80qjZynpGadd4QSq85YZ0yF+FBDuXgX0rCX19Ay0iLkr7JoNKRLY/IwcPRIg6oyd
	 mFrdMp1nUDb4m7N8pP130Nlr5sqKi9OHJ3AySFsoYoEHWTiczS9uWCm2tWm1nY1p7bXWS
	 x7hxy4HRoW2LuwjK7NjqoimeP8O+FJt9bJPQdMwUh7+q19qNFsshN9BlKT4Tufy99vg3t
	 jQwPb0+ZZTNXnwF0spBW09mN/fmcQ5gK7eA1XX/0V2YAJxBKZ8GpN1oP8ePC53oAU3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=eY8UQvEJ;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99A6606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 09:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A99A6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=eY8UQvEJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796895043;
	bh=aEk5H9Fr4zu0FKo56HjFBG4XG7EGFieessvuR2DCtLc=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=eY8UQvEJL2VHQt3ZBUaaBar3Z99tDSxcZNyZ2yBnQDq7X0pWoTF6w7tdLSWOpeOdS
	 m8JNVib4xNbIh7DVF6kxvSuBAooe6aAoMPmhn2sqFwXnp2u9cv3Fo5a7MVGXtOoc1E
	 MVS/ZEdJhF6KV1XzPZ+n8BbKpRny2dUBaMfm784aQFY0Y1EUYls8BzjovZSaK3f47n
	 a/V3kqFqohlLSCPLbF8Yplt2DJzAksZ19Wq4Yn/SI47hELEloROVG71YQtAINBkgj4
	 6Cj2xhXGi2jgZ71kSzSOB5wdWwFsJ4TydjCG9FkX9KfAv32ft7fYHZdJXor2Gyh4nk
	 V1W1IBgCr72nA==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2F70A17E0BCD
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:30:43 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v7 4/5] device: Reset Security Level and Encryption Type on disconnect
Date: Thu, 10 Dec 2026 10:30:35 +0100
Message-ID: <20261210093036.2403214-5-frederic.danis@collabora.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210093036.2403214-1-frederic.danis@collabora.com>
References: <20261210093036.2403214-1-frederic.danis@collabora.com>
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
index b16657da9..636b22e57 100644
--- a/src/device.c
+++ b/src/device.c
@@ -4157,6 +4157,24 @@ void device_remove_connection(struct btd_device *device, uint8_t bdaddr_type,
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

