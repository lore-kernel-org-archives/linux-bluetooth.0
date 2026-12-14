Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269599;
	b=Qr2nkdUc3Mxb4b8He1qN8ib60dVMIroE1Qp/zWtRlvjL1piG8eSdJXlMCvDaQgwVyaaX
	 0Y7kTV1LIFeSoOx3xBFq1Ozd4TVBPLXighPp7azNFoJuWjPE5IiO/QjkyUgPF1G+9hrpp
	 1uAtVAtBydL/veNSDPqfchig/dvj9p83NWYFvm/VEY8bJZ7G6Po48/ChzMYnAouEfH5ei
	 4khMr+lJNWEvyQDKxMSqkk9Wb52vLLFmDXfq+q9WF2f+yXURr8aEA5iflNUAQ8QcKXneB
	 ZvDwU4hGMxpzNOmIVdnP4phKxDMU0L+2uNBpJTaTd6Qnaj5rJRSKj7Mlhx5NW8PuL3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0bquDcaeJAcP/AuSsujZKrr5rcZnNfbqSlhKHzG9nt4=;
	b=zJekQyFVXvJ2lrZx5YaSnam7i42u/MernTTlbynWXoYZ7FML2EQ2gTrTUUvCu3u5Az6w
	 kMyEmn4xixA5/lgcb8rWZRCqWx9a4LpDQwTfwmUuv3CiZLywS7nHDKeqF1gtuh1UPJOsG
	 sBonFk5O6y1Oy38tKJqqstQXCIXeNylwAH37UAaMQ9/DkFhDbmzYr/NyGMONt83+FD5ef
	 eQNIq5eLMNzcwf1+eKqttty6I5Lvp24NzF4amxVbMAlY4Aaf69gDMZ2I3tcpuJRNM8HNt
	 wafSJVpze5K9gxuOVxgBhDl8cuBUagKj3W0ifpl0Ck8JHNL7LNkJakO8K0C/uyMfONQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wBdVv8GP;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB36606A687
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB36606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wBdVv8GP
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f03f549e15so2249910e0c.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269598; x=1797874398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0bquDcaeJAcP/AuSsujZKrr5rcZnNfbqSlhKHzG9nt4=;
        b=wBdVv8GPeBB6PIgCIsRP6FRhXhIrJ1p/8rltWRVgGhUd+FZEAx3y3Ihdoa5W2vmUe/
         fqWCHxXNyMHtLE3FIrRcy/eISCIhid9Tc14OvJPNn2EU8Ekxk0A9D2/FNfB1cY9FqiY/
         /TCc8ec+KCtc/VbC8vhji3WdKDJryNovzA8CJUNjohh4W4Wrh9fCSxKAYnEki+hF4NSE
         +UeBDUIFz21EmDaT5T6gtmpi1BgQ7Wq2hLd1fO4sixXtMCE5YDFHkvnSLozeqpYBWA43
         Pjit+7ZoQyO/0jISHIn9cPFMVCrl8AVVnc6uaGv4m9d2GD55F4AHjvIONFjCtj1TABJF
         cIog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269598; x=1797874398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0bquDcaeJAcP/AuSsujZKrr5rcZnNfbqSlhKHzG9nt4=;
        b=qwsObfgm5TWujw9IM5UGgM2ctw9OwFEth1ayW9Afyw+wkWWJTBsQp8R5F6P7um25D+
         zKbBR41y9x8eo2vYbJ+iROygv7M2avJHl4JtC4lgGAsaYV27lo8X8nXmIJ+g98la81wr
         xP7M6Z1lYjKdAnbxPS7H3qw3+e6q2tcl7pL4LjkFA2mGmwPHsZMa57XwC/AHtZ0IENEk
         RR87c78yT0MjQMO3fFebxaig2pBQaS8/DNA32MnRBXDNHN+PyZ3roBDUNO4jVAWqsER0
         Wpq1GEVkCyRrI2t4zXD5eSRZf6xjMBLmGEgn7H4fP/UkxhSf24mtVcsl9ew2SqvjY0Jr
         d/aA==
X-Gm-Message-State: AB4q+uEzWMEJ3y79WoRUSGXPCkTijCEpUzGqFzwv59Mh3G7pBuE6U9Wg
	WB7J3yfOZNCQ1nzjqfgnXG9eD1CeY2UKQgu0QIYsuWQj5NUDunuKCnCx5kdsfc0w
X-Gm-Gg: AZFdTZf0rG5dQ9rO/LxPazZc6xyGT1Oq+a4ZqLtqHm9p9wTVWlQEUVLvCwHvspQh/4+
	nNi7KOWUFp98KO+1+2tySOv+HM+B6SlymCeubH36QNFIFkILhU0sa0vUxptCOo319zcUqI0187O
	XePht6ggNassg4KOHh6yHXixdegdCziOSBz213qSlKJg4V6Oso9ApOt+V1fdOpEkhTsP/aFMjys
	ithbuxgHWKB+fOQaXWrnd39GhCmGwouJ3OolikBTjOJ0tZu8yhlq9z1HKdgyy/Iv8iLTDwvD6gG
	MyBByYJXc0yMSj+SZofNzu259UKK7SIBtZ8+FGpqnxND4eW3Wxed/Bux+/MjOE53JLziY7ntcD0
	8I5dQrPxzkR3Q9I+EiuzWHaUSf6GQ0iUv5eMiLi88ts1Njm7uklDtCCoaOcFMs9RMuOJEMKpC1h
	9Lt2zKBA9axbTnVXLdTn0WKcKed7zkCbPSslvHBM8E5yFsGNBuXMJp6sAe0KNy/DleKYkf9kb0D
	zt6OV9jFm1iS5vANATD+Ifqqodxe/Y2MoJvcmNdxlJ+8NNlrt+RI7g8Jk7Z6nHBhYqkp2jnBjRo
	HYlCxwOcMQOBWPHzKTIPvnyKn55i851ufeLYzKUg/36B/UI5tADoVDxM+Uk8n0id902o0PCwb8G
	cBYsKjz3W4rksAdQLHvBKHyfFsfcBZxt0pxKqmJ6wV605TsITUWvgTfI=
X-Received: by 2002:a05:6122:6e13:b0:5f0:4e1c:cfef with SMTP id 71dfb90a1353d-5f17eada0eamr4361263e0c.23.1797269598242;
        Mon, 14 Dec 2026 09:33:18 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.17
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:17 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 16/39] device: Fix accepting profiles before connection is known
Date: Mon, 14 Dec 2026 12:32:31 -0500
Message-ID: <20261214173255.1070867-17-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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

