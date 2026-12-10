Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937132;
	b=RdyDl5d0sw/hGik9URpN+V+AWCrhOQhv1htP/Y4AthoX5XNLDV+YwlKFqCxMtnXpU60o
	 /G3awxq6RFSYqIYD2UdAYutcT62khMaV9l8w4Tic1yeRWbKiJpR5WOa06SsYKSMdYTqMf
	 LJiwQE3kfVRzdgQ9BGn2W6BJPGbaHvJLgEw2Zr/O692MDli4bPTP+zepTMBRZ3S0y+xiQ
	 LbTbYFgoxo9vPHePrWOOqgFbUrdyZ1pjebYws4h/yrwjDecEx0bs8bNoLMr5ATduLw5b8
	 gtHQetBxnuhFQj+5gMzraVHHGdHQISCOGx9NeVO8uXJuMU0NXK+mq1bqvkoxWogdkkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0bquDcaeJAcP/AuSsujZKrr5rcZnNfbqSlhKHzG9nt4=;
	b=iLW7mDCuF8m5haRXFoYwkzzz0X5FWdvI1Vi/+btvn/wIHUzfgFxt4mv1QwccTAiA2FiS
	 IJYxbCz8QSSMIhSVbHC7+h9uThKpx82+kWxmsvhiY9h2exfy9GP+Vp03RC6xoS370lTMV
	 XDop7K4pQaj8sZAtGRu0t1+7hIe8K1GLt8iQ0XjMEMm8IiNGImbDpA62d5Cwx4QqDCuQT
	 SArJ/9bJ4JcVofywOAg4hrri09UBV8ZXBo4Omzsw4XdX8e8qCa1r3PMfDSDpXvBYQLG7i
	 HLvV53Vh6EmCTMf8HqYDPDBfgjDaRi91aVi8Vmlmy+d9zyUsvYqSPoESKI6/gWXF8Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTkBEhCF;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B88606A330
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75B88606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTkBEhCF
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5c9e7731b34so146378e0c.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937131; x=1797541931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0bquDcaeJAcP/AuSsujZKrr5rcZnNfbqSlhKHzG9nt4=;
        b=aTkBEhCFjONtRyJrfCs/EilH232jyR6xIqjvPJmOehlhH+JTYbPeeSlDRKgqqjRq6e
         5HUrSAgqpSYhy9Dov+uj6JRmSiY/6PduWcoDj0DuT/ciW/nZBkazBzwd1/r5EET+J2ZN
         Y852XOYIQ+e8Vh0wuZDh9kXffMktx/WmY6zup0P65kRYkcpnUASoz6yiA47H8G1GBBjv
         zl505Tg7q5lA51xzM7o+uTHH6aQFEzwnwj8abXWYIX2yLIbRX7CloIhoWrmhq5UwcowS
         BgZZIktJqL1BYNBbqIKzIESBo5CnPbqp5e7QjBcJpexDRLT+fZqss+1nqiMyv9mqdcCm
         BPlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937131; x=1797541931;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0bquDcaeJAcP/AuSsujZKrr5rcZnNfbqSlhKHzG9nt4=;
        b=ZXLRrduIoEtZENoIQTxwVmTiQ3Wh0KhI8rcQSqk/nx0aUr4ufEG6I84m7rLfxYyYO2
         amTzQWA3iJZjJL0trMVkMnfC09kNc7b7fRyXSsO6Maa3GlH7zMXmq7bo1Qig+XDOVkgD
         gqI8lwHb1Z5YnreKmPkvFltEhyH2NbsWqmfpdjbLQiMDcTbZQZT8+ywNT/qyF7BxV5MR
         o1O9jnW/ABKKbV32SwC5fpjSKZv8C4muUjZvdlYdWaULZlzJwyDvWM+X5GuegtshkvTF
         kjSpwx/2pLCudbgymdkkTgAdNMhBq4HE13go971ND7PxaqnifqHSARPdgOxWAg4qogFU
         FoAw==
X-Gm-Message-State: AB4q+uEYWneI0V/PzpTCFb1n9eqUcEVHMT7eK3oaEeNAP7VqoI26U+pp
	K+SfnspdKDmQJjL9J3EyggWkbGzpF+Lax3xoUPjAPaA2JUN9TkgqMchLe25d7N29
X-Gm-Gg: AZFdTZfGi8F9TTEK/ZbBTmH4I8owc/Nfj1F4or5lcu8etdaHY2Dl4/5+0qui0JrPONs
	qn3hAbLebfWq7EcBAKhHSqKGsD3v45X6DNVOEk/zfkGLe+nNCCeox312P8AwvwiDJHljVu8LCsG
	mj29+SNbEI3qQ9ocizEa37BolKra04zdk1FtT8ALCbzDh3h1XSXD1603LO34w0fL24Z8VtBp7kQ
	PHAbXAM3d2pMxeJ5VMpFqOXDDTz8VpVQhsXYhokPsPBE3Sq2c7xahLmoj8kjgvtc4pbrIti05mI
	MHQh0kkZPKIioeps52VSMDkN9NwpgHOTyya+ogpB5VgsbSwKTWXKTGGq+hdgUFjKuX+lNpTKYGc
	tjvxlNYH57jBobZJeC60jlPlPzLF3J/ZLSnVPVxAE6Sr3Sz+my5FQSEhTlYze3Pmi6QtiDDiI6F
	Ya9FHxlBUJ8EidlLoD6I1lwYN6h2vMIFSk0M0aZnCkiM98Jn/2yF03Mjf2hyPhq7S41frA2y6Za
	qthEwr0VUL9Xw8dlhNYO0k2WH0BLlzyIteK9rmf4mgmRT6mRb8tfSLruYGreI2odfPvQymH0A7r
	orHSL6YhgfTyzwkO9nez7ruVGcns2cajxGRhsiTgVt/hoDzWcAru+UHwYner1/HqoPs89KFv5qW
	aQX43fZTDPh+v7BW5SE42dUUg/INfGgqrfD4mcf7/FW64oPgqLzVd3DU=
X-Received: by 2002:a05:6122:438c:b0:5f0:433b:6ee4 with SMTP id 71dfb90a1353d-5f06760b88cmr664690e0c.12.1796937131437;
        Thu, 10 Dec 2026 13:12:11 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.10
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:10 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 16/39] device: Fix accepting profiles before connection is known
Date: Thu, 10 Dec 2026 16:11:24 -0500
Message-ID: <20261210211148.3821870-17-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

An ATT channel may be accepted before the MGMT Device Connected event is
processed, in which case btd_device_is_initiator() tells whether a
connection attempt of our own is pending rather than whether this
connection was initiated locally. If the remote connected first, e.g. an
acceptor reconnecting to its initiator while the initiator connects to
it, the profiles were accepted as initiator, so the acceptor also acted
as BAP client and configured the ASEs of the initiator with the same CIG
and CIS IDs the initiator used for its own streams, which then never
started.

Wait for the connection to be known before accepting the profiles.

Fixes: 73b301372b21 ("device: Fix not setting initiator")
Assisted-by: OpenCode:claude-opus-5.5
---
 src/device.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/src/device.c b/src/device.c
index 08a921cef4e5..65db94d1d215 100644
--- a/src/device.c
+++ b/src/device.c
@@ -206,6 +206,7 @@ struct btd_device {
 	struct btd_bearer *bredr;
 	struct btd_bearer *le;
 	bool		pending_paired;		/* "Paired" waiting for SDP */
+	bool		pending_accept;		/* Accept on connection */
 	bool		svc_refreshed;
 	bool		refresh_discovery;
 
@@ -857,6 +858,8 @@ static void gatt_server_cleanup(struct btd_device *device)
 
 static void attio_cleanup(struct btd_device *device)
 {
+	device->pending_accept = false;
+
 	if (device->att_disconn_id)
 		bt_att_unregister_disconnect(device->att,
 							device->att_disconn_id);
@@ -3936,6 +3939,8 @@ static void device_update_last_used(struct btd_device *device,
 	store_device_info(device);
 }
 
+static void device_accept_gatt_profiles(struct btd_device *device);
+
 void device_add_connection(struct btd_device *dev, uint8_t bdaddr_type,
 							uint32_t flags)
 {
@@ -3972,6 +3977,9 @@ void device_add_connection(struct btd_device *dev, uint8_t bdaddr_type,
 	state->connected = true;
 	state->initiator = flags & BIT(3);
 
+	if (dev->pending_accept)
+		device_accept_gatt_profiles(dev);
+
 	if (dev->le_state.connected && dev->bredr_state.connected)
 		return;
 
@@ -4087,6 +4095,7 @@ void device_remove_connection(struct btd_device *device, uint8_t bdaddr_type,
 	state->connected = false;
 	state->initiator = false;
 	state->disconn_reason = reason;
+	device->pending_accept = false;
 	device->general_connect = FALSE;
 
 	device_set_svc_refreshed(device, false);
@@ -4923,9 +4932,23 @@ static void device_add_gatt_services(struct btd_device *device)
 static void device_accept_gatt_profiles(struct btd_device *device)
 {
 	GSList *l;
-	bool initiator = btd_device_is_initiator(device);
+	bool initiator;
 	GSList *services;
 
+	/* Whether the connection was initiated locally is only known once
+	 * the MGMT Device Connected event has been processed: an ATT channel
+	 * may be accepted before, e.g. while a connection attempt of our own
+	 * is still pending and the remote connects first, so wait for it.
+	 */
+	if (!device->le_state.connected && !device->bredr_state.connected) {
+		DBG("Waiting for the connection to accept profiles");
+		device->pending_accept = true;
+		return;
+	}
+
+	device->pending_accept = false;
+	initiator = btd_device_is_initiator(device);
+
 	DBG("initiator %s", initiator ? "true" : "false");
 
 	/* Accept in profile priority order */
-- 
2.56.1

