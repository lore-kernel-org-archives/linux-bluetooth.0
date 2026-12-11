Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005886;
	b=oQ2psEoj3aTHzHKZJJw7xfj+ZVFVl8Ac4ZD7qWXpqRrUVsnmgEdCA+CObCQg3/BfM39F
	 HZu6irflGLse8685cYesQAKV8Zv6f3ORrhZGpEvNs8d6NCdRsUPb4ZPKrHT9m+FfDlUqM
	 UnZzOKyE0Lz/74eSlO+MJ75ZKZbOmimk9ufNAq+qGmLF2Os0Emusde2TUytLl/d/fV6Y0
	 V57uHmEOLBl6MZkVbRjFWRKUGfocLwGx11ujVqqDYXQG0scMovWJsZ004ijg9de2qN93a
	 d6IkmRW1L3rxHfV8RoR7F+SGJnVDG0sIBRt4wkVdVaVwxSGZP3uk1s9WRNYxiObyFEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0bquDcaeJAcP/AuSsujZKrr5rcZnNfbqSlhKHzG9nt4=;
	b=zF9s42vkeo5B8UJXeXFb7msy+oD9QqraP8/leTOsuVEwajHutK2SQTbiYO1FBWca7mhr
	 MtRDVhoSE6jcVMgCLTAZWIIjQ7DvFxXseaZ04f97QSBLrk8tkSJ/JOLoViwiz1rjGKaWw
	 6VRw70ie7xUEQo45LC+iZQZHS+ADl/ntU/674b05Vk1S0j6bfr3Nx0J+9rT9O4k1NUsov
	 TDEmrNjxhs+tbSVBSvYYvdxVzfzLvOCZLGpBwkido8cMf6dZDWftjf+nWQKH22sLZ54Kf
	 WMTOxkq17nIipERYxkBX3Ro/b+n4aAJBw8ePBn9Gq54yq0P7UCqKEJeKbiz/ZfaPqUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFzI1jdO;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C32F606A6AB
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C32F606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFzI1jdO
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7d2dc1ac787so373033137.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005885; x=1797610685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0bquDcaeJAcP/AuSsujZKrr5rcZnNfbqSlhKHzG9nt4=;
        b=LFzI1jdOTmE7fzt+4e01SV0KWVwj5MDBd59I50NahUy//NHvpWnkopdV57kH+A4nVg
         Pcefmjps+xK/X8sdYDSkiffnYidUYiJYND4UCANyzDeqJf8wU1njHd68tHz4oMR2x2xv
         TO2xevnI3uuJiAm9/H2sHtcoPtgwjsurF8d9VhOY9zn7r381ApL3v8TuJRPlHYmQNLS5
         xvKY216QHobBV+h7gz+sgm4SOfb8FTQSARxZeLeeMPub4yXATkuGjZWRug0a02cTzgiT
         NmdRGQ0EGdHHuAD8DuoY6MC7xo1QkcLr3IUoCpzOD3TmTZFljMBtqDopOVobc4eXmE3V
         lYCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005885; x=1797610685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0bquDcaeJAcP/AuSsujZKrr5rcZnNfbqSlhKHzG9nt4=;
        b=raToixiY/N4paQ8bYeGRbecPMxO4ehc62ExE39FpRvRerdx7caG2K7rBP1roaxZTw3
         ABYMzPg6qtYTITz20sX1pa1tkPVLBcs57JIQ1C1yhOmyKMkJV8xRZ90ett0AO4y6zBX5
         9JmaYOinj+lJ5ORXgXsJK27eZOdBnfZHRR8E+PbWCWM5nXNCm0fuJBVSNO9g2cHJ8o9o
         KvbddpoxBNjuZXPR57Nsg/52iJwZsqhA2NIQZkQnb+IaA3HJoK7TbAQ1k75MAWv90Pd/
         kPyrORn7vslW2pniuc7uLPgG3fpQbitDTfR8Aw7JuOSoaRBSs0FOnHpBFo9GO+J0fkjA
         O9LQ==
X-Gm-Message-State: AB4q+uElA50+7IKTREWVn+UTbmvIvZ0F0YYzGYLKShsnOPwOAsyA319K
	rFYsOMZ05GSuFsZv6PAS38djL5vdhkaFnONVhIpy1i3+MNuHJjs7UJoo3iHSkZUc
X-Gm-Gg: AZFdTZdAWthjMy36m//R51GVflXnUFwDPCOBSEd5kFBbgpB0c4eQva6+mtbzNvvtFq2
	SNuQ8aJYxmEbYOOZ0GBd9OV6aAyqy0OaDZ00DyxbmeB6QgU8L58M1zqPx52btuSeTb7MwF/pkQu
	c/5ZoNrB0uLRHhuR5P06tlkdZSnem+2iXnOACFZzUiK0nvu8GQvpWy+Rk54n3tfC/UzbIXxB9WR
	O7AxfyT9IRXM2imwij5OB9mPGATkKR+YNZ0O4Npb85JwGXZHGtOMFYv8k77x6ds5fdLDGVeVzht
	PWUAnnB99u8sXaisJ+XdykBgZu/ZghARQh3Qw2HX2KK4a/5cgf3F/HpbkuSuSyzPIPP+kasGmhJ
	1ExnEgrHrW/43lJ5b9NlyPMCD8esF5TMu8YKJt1t+K5QVsR6ErMUrwykTwUz+bsFneXhp889/dW
	GpmwtWYNu2bblhGLescoi/0TpCdfalHGY9/DHwUusp+B28k8Krs160ZamclSZnBsNNYSphRG5Vj
	hHErVlXDpie/IgmDfmHW1LZ5hKvzP4axw2yaL2MHX0zCKejT0lGRBIUj/7LvrQRD6Yx0H4BH/fa
	visIuxk2R2YOtSfAYiIiKDacBQ4bOFI/+DXh7Zj9n0B/Vpkc7iXw4uYDPmLUQSjxhJk6QfGcwnQ
	KRzW1kxeNyPEgNKtJMT6HVl61jxcA3rvX6uiV6cdA7ikqiKWCHZZ41hY=
X-Received: by 2002:a05:6102:292a:b0:7a6:d11b:16ea with SMTP id ada2fe7eead31-7db731f0825mr2585098137.6.1797005885220;
        Fri, 11 Dec 2026 08:18:05 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.04
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:04 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 16/39] device: Fix accepting profiles before connection is known
Date: Fri, 11 Dec 2026 11:17:20 -0500
Message-ID: <20261211161743.4125097-17-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

