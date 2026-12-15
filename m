Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319746;
	b=O4rIOPiAM7brIlQYlTpfRJyUe4Ys5e94KusLgKcW/QCBrUbIJ0D2pvUB55zb4v36uMnb
	 La/ZGM141SpDT9Z8rMqyY6E+scuzNGXIGuIhCLv79v7FiPwfg79KBw8nYF95kh9GJuhin
	 P5idBvoidDkMKI6pdotuD/i8TlGX+RUQbu3pdJgvbusm409w7gjCY2Pm4CcfGKRk0rQIl
	 yofpbOe7EFlMU9UEL3PEJhgSDM5q91Z1BBfoeX0LE5pYWzCWHbuRo/dKAxQaULH/tSivc
	 JxX/iC3ykVxs703vljtM+dpibNjFYhpm0/x4mU/ckSkxpt6bcYa6XhXSDdQPMZJ2UDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319746;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jMX6PTMZ7r2EoRX3go3b96+F0+FNsk5KVxAVDejnh10=;
	b=qPl7uYQhJz1yLvnZ6euSMeLL2OLMzlZGM7VdJVQY9GkYV70jfDkeAoR3fVGFZFeLIzDO
	 T2i5NqwHUcwFnUtTCzFkTRupXAWKcAQTKSTEXXfZzcRCJTOv/SUw8DKIxhtHKIbrFGDZJ
	 uz5bKhZSVbL0zyOHEDatd7WpFzvGU9As38eE1tP33/K5eKf6vz0+M7kwuAhaqgIwQr1Ws
	 F5FuBLLs3uOsuxHzUhdzImw52X/pBFKqHcTK6RLD4z+ZKSQ0B0B60YjBwbDqeBBis/jQO
	 /TWxOChdvCrBuNYOPYqn6gXAWOHPmT6+Etj0V/Attpb5iwjZkoUu0pwugR21BYV0k/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=iTaytry0;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9595D606A324
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 07:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9595D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=iTaytry0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797319742;
	bh=FitxR/dbdQwNJUTdRfcU5U1Sg6egwWYOVaKKbaWV0DA=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=iTaytry0Qas3gEG5J9rSrIbJCweUC/C8TGxQrvv1FCDJeBXKy50dsJS7qjfbBDM2P
	 GL/at15JUsWWGDOF5yVzwmGYBVThojt3Aup6K9KoYws/JGhy3ythD8RYhpLE0tebm/
	 BENI2b0xo9HSkNB8Vwe4iN5mMvlzilj4PKVhIsavNnzYUe1/WGIA99wVHUTq8KSrgD
	 dvUrcx3NKxEcELYVTepgmt5ApiX00KVsnU8qP+JV7wRn+jvRN7p0rYY+fN81HN+God
	 fb+ZBUeqFo+oaUOmpaxIkeMDx9atyoEIuFWhO8myToN9iIEqG3DGs97JtrOZeOOPDp
	 elHn/7aVu0XcQ==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 519EA17E10BC
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:29:02 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v8 5/5] client/btpclient: Suppress duplicate BTP security-level events
Date: Tue, 15 Dec 2026 08:28:49 +0100
Message-ID: <20261215072849.2932468-6-frederic.danis@collabora.com>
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

SecurityLevel and EncryptionType can change together for a single
security transition, and btp_gap_device_found_ev() can also replay an
already-reported level on an RSSI update, so the same BTP level could
be sent more than once for a single transition.

Track the last BTP security level reported per device and skip
resending an unchanged value. Reset the cached level on disconnect and
whenever GAP (re-)registers, so a reconnect or a new registration
still gets a fresh replay.

Assisted-by: Claude:claude-sonnet-5
---
v5->v6: New in v6.

 client/btpclient/btpclient.h |  1 +
 client/btpclient/gap.c       | 13 +++++++++++++
 2 files changed, 14 insertions(+)

diff --git a/client/btpclient/btpclient.h b/client/btpclient/btpclient.h
index 54f44ae9a..4de9775a2 100644
--- a/client/btpclient/btpclient.h
+++ b/client/btpclient/btpclient.h
@@ -30,6 +30,7 @@ struct btp_device {
 	struct l_dbus_proxy *proxy;
 	uint8_t address_type;
 	bdaddr_t address;
+	uint8_t sec_level;
 	struct l_queue *services;
 	struct l_queue *characteristics;
 	struct l_queue *descriptors;
diff --git a/client/btpclient/gap.c b/client/btpclient/gap.c
index f4bb99691..a6e967dc9 100644
--- a/client/btpclient/gap.c
+++ b/client/btpclient/gap.c
@@ -1824,6 +1824,12 @@ static void reg_def_req_default_agent_reply(struct l_dbus_proxy *proxy,
 							entry = entry->next) {
 			struct btp_device *device = entry->data;
 
+			/* Force the cached security level to be resent on
+			 * (re-)registration, even if it was already reported
+			 * to a previous GAP registration.
+			 */
+			device->sec_level = 0;
+
 			btp_gap_device_found_ev(device->proxy);
 		}
 	}
@@ -2449,6 +2455,11 @@ static void btp_security_level_changed_ev(struct l_dbus_proxy *proxy)
 		return;
 	}
 
+	if (device->sec_level == ev.sec_level)
+		return;
+
+	device->sec_level = ev.sec_level;
+
 	btp_send(btp, BTP_GAP_SERVICE, BTP_EV_GAP_SEC_LEVEL_CHANGED,
 					adapter->index, sizeof(ev), &ev);
 }
@@ -2616,6 +2627,8 @@ static void btp_gap_device_connection_ev(struct l_dbus_proxy *proxy,
 	} else {
 		struct btp_gap_device_disconnected_ev ev;
 
+		device->sec_level = 0;
+
 		str2ba(str_addr, &ev.address);
 		ev.address_type = address_type;
 
-- 
2.43.0

