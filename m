Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584265;
	b=Q3z0C9LvFnWgRvwpK7MYNBDzQqxWyaAg6iB1WoI17+g0jsihJ7A+oWmyUhnlfiHGX6as
	 wDK2DHLi8nnHXVtwyKc7RvOWsCTBO/dJuhjOfzDVmcnfVk9ciKlvft/7NA+M48ToGQlIP
	 +g6F1+xUf+/nMI+pJwybCE/Ruf8m8mMw4fD/swY3YTdIxPuinJsTzzwOGfzyGBNxLS+PH
	 4V+X+LI/xbz+GJzCPBnmeP8QYKFPYmoeiFETZFyQkMPryIA6s2MfOSM67GjtbauXV1ZWw
	 ksRaK5JjNMCPlzn6X3D89o7tN8+Vbgg2chdzToSqPYpJWiTYh5pVJxPgebhnb5iKtXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AMH2lJBzcObPCLI+GW7wqRYpZ2EgsLMTJByAsmgthz4=;
	b=gEcemWUEEHIKdy8e3y+NCD4n8EzBWfjiwR2/4UrEPW3JeOa6zMP472rRTPWOkPPeMZLa
	 cz8XRfXJNha67MtlTEwk1Fmdtyst3UnOq/6LRRlePI0x9DVoPDAoZ3PsPlID6krnisqmi
	 ukCJt6u+rSkq9wwedzEoKJAB1O5P3WE0DTgcryCqcfoqo3TnbxF/HduZ+jhysVPTxpabo
	 EgPY2IXrd3TEr0utezwoGTMT21P/H4JimfpQbKEXMcsAlGUHrfSkUJkZmrrjtKnLzVWno
	 MQln1MgjK0+30b+eYCOZRiI9GIzh3VuQaE8lSFCJN7UFRUS9aD74BgO7OZ/UHGPc1Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=id8FgoMn;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0278B606A32E
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 08:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0278B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=id8FgoMn
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1312813b3a.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 00:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584264; x=1798189064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AMH2lJBzcObPCLI+GW7wqRYpZ2EgsLMTJByAsmgthz4=;
        b=id8FgoMn5heUWozAzr9UHtb+lyZjrgpzesF3Hh9W4S16rizdZjDZg0tQozMRZleJuM
         lOMNBcstWwHnicBfpy414tEXCUG/PnOjeTq4GiRUuJs65X2Idf9x1WgYt4IHDTx210PQ
         TVsSK422XdNOEwWP+0Yc3wTiXO2QTZ8ScTzrQp/OjW9JQgmuazjhzX6C9fZXQczsG4Se
         vGopKBialrLGDMgCDwu0Sg5Rl1rOROB6xU+JKvahogTSr2zVwrLc4QQkVGYsCTuungJZ
         YxbjjVxFYHDi/iowevyFCMPt+LfZNg9C4NKTN4PZCXVm9F3JJ3cKKpr6Uk4QSGrbRmBO
         +eJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584264; x=1798189064;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AMH2lJBzcObPCLI+GW7wqRYpZ2EgsLMTJByAsmgthz4=;
        b=u+ZwSKVoHtoSpto2f+wd7ZLOqNeUbuyqDHzc7tM9dTx9zQBzyHTh0aNXxXJeG3XoGG
         XSUH3yp//poS+qHkfkoicixv9bPssWXOEjGzN9SETgCHbH+5M7er1Ol74M0kPGmrImWD
         +EzMQtxAofYPimXn4KwZPV5W+qEg4YXM3cWdGsbfxsVbE0Uw1rr00uVR8Q+aEY7OZ/fX
         AgiOwdANvWoi7epfG5roq/CSmpJRnuH94hIaM6ZOXxq4956eJKaCKa8OcDx0lYmJmL3i
         RVnKZLhzy2ufhpJFCdUsymlJuPxXRjGseDkDwKOIiB1eEiiGEteDwHnBfSO+Nn1T9bxb
         TZVw==
X-Gm-Message-State: AB4q+uHP+qcWG8moAxqFxjxZQJnCQWX6g2udgBbR5K+Z0XL5j7a18CR8
	dZk8xM/agFAsF60eMToZiXvELelBsVaeRTUaP7BKrhfjL2/ZQqxxdGvjHXik4g==
X-Gm-Gg: AZFdTZdGWDZZLKmDzEluV6DqUtvcxvf/e09gm+/Sy4JrfaiaTqS43Hf0TpqgTqeXSC+
	aHJhB/9A76uR+DnTFtgRJCocc1FkMtGQThVe7f8IxSl9YcKy+bSYBXpF87rQWWZYmtPDycH8CGO
	Y1U+b1r9FKU//YIDbfZopR5pbFcSpsDEeU2l76oBrfXaUNIbWqJ4658Vjxx4oYZ2r260x5ETSUp
	xvq/KIshH7TFdQSussDJHwo3XHy+/kYNSEKG4LBQa7AI1gU7xPPFKAujfY6dOlWM1ohJLMvzMdX
	3vkLNhVdFFMoKO0HpS7FpeURDGaeukTUTiaSTRC2qeseFDp8e2A7A6Bx6L1izh1CiEElufOeRuT
	M8sVvT/uzFK2cFoguyoPf2MUUXbSU6ST+DzgTQxO4i0emu+1ceUqk4WuqmA0PeshVf92n2saIB9
	fXP3JlGhv3C6wv8LBMdi9B4iKqZNR3QTVDX8+ZG9KCGE4NE4bvc0aUECSyN0TevLfSFluLsC6HH
	JUuJknO5bJ1fh6/NklFh/xrweAZrD7+9sPuDXMYd69vra6Na7f16mQvfemOWY4yZ8wzzlOxc5RU
	PdQj3Mr5sjdD5G+sVe78FKDOt2Yo+EJ/ams2Ru7sOFvImd/pT+i6n34RMuDK/VIC01X0R0ikXZZ
	iKg+zq7TCge6esO93U6ARh3xs2E7NkjfyZrBzdw==
X-Received: by 2002:a17:90a:1c0f:b0:3b9:7019:b7db with SMTP id 98e67ed59e1d1-3b97019b911mr2778705a91.52.1797584264210;
        Fri, 18 Dec 2026 00:57:44 -0800 (PST)
Received: from odyssey-jamsil-ubuntu ([211.219.70.231])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d79cdsm20662523a91.4.2026.12.18.00.57.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:43 -0800 (PST)
From: dean lee <pqzmggg@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: dean <pqzmggg@gmail.com>
Subject: [PATCH BlueZ] device: Don't remove storage of merged duplicate
Date: Fri, 18 Dec 2026 17:57:35 +0900
Message-ID: <20261218085735.341931-1-pqzmggg@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: dean <pqzmggg@gmail.com>

A device first discovered over BR/EDR and then over LE with a resolvable
private address has two device objects until its IRK is distributed and
new_irk_callback() merges them. The merge does not free the duplicate:
it keeps its BR/EDR link and, when it is temporary, its disappear timer.

When the temporary duplicate is removed, by that timer or when discovery
stops, btd_adapter_remove_device() removes it with remove_stored set,
and device_remove_stored() deletes the storage directory and the cache
entries of its address. That is the identity address of the merged
object, so the keys of the bond just created are deleted. Nothing tells
the kernel, which keeps using the keys until bluetoothd restarts; after
that the device is no longer paired.

This happens when pairing a dual-mode phone that advertises with an RPA
while GNOME Settings runs BR/EDR inquiry and LE scanning together. With
current master the duplicate was removed 21 seconds after the merge,
the info file was left without LinkKey, LongTermKey and
IdentityResolvingKey, and after a restart no keys were loaded for the
phone and it was no longer paired. With this change the keys stay and
the phone reconnects after a restart.

Mark the duplicate as merged and leave the storage alone when removing
it, since it belongs to the merged object from then on.

Fixes: d9294d644930 ("core: Add support for merging duplicate device object data")
---
 src/device.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/src/device.c b/src/device.c
index 2d385ed04..062c99011 100644
--- a/src/device.c
+++ b/src/device.c
@@ -245,6 +245,7 @@ struct btd_device {
 	GSList		*pending;		/* Pending services */
 	GSList		*watches;		/* List of disconnect_data */
 	bool		temporary;
+	bool		merged;			/* Merged into another object */
 	bool		connectable;
 	bool		cable_pairing;
 	unsigned int	disconn_timer;
@@ -5542,6 +5543,12 @@ void device_merge_duplicate(struct btd_device *dev, struct btd_device *dup)
 	dev->vendor = dup->vendor;
 	dev->product = dup->product;
 	dev->version = dup->version;
+
+	/* The storage and the keys are keyed on the identity address that
+	 * dup shares with dev, and belong to dev from now on, so removing
+	 * dup must leave them alone.
+	 */
+	dup->merged = true;
 }
 
 uint32_t btd_device_get_class(struct btd_device *device)
@@ -5731,7 +5738,7 @@ void device_remove(struct btd_device *device, gboolean remove_stored)
 			store_device_info_cb(device);
 	}
 
-	if (remove_stored)
+	if (remove_stored && !device->merged)
 		device_remove_stored(device);
 
 	btd_device_unref(device);
-- 
2.53.0

