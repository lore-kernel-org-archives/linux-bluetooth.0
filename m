Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584984;
	b=s3te1nEppa5nbEQg56USD8lZrI46vXrN8GIKy/kySlgJOp012PlnoXCmeZgRLY3EOXWm
	 huDvMVBbEfw/TtxRwuxbGfeFgvD7kdkQgjH2ykagV3QKuMdHnMvX3YiPgmu7YzeEhdOnN
	 j19y3DWc0K1t7MDaHnUOl2UTPSrCx8nB0fkAVR1xPoI6ukeduTsgq2FQdFs7BMuSEYaUI
	 3363jPa3V4EiNQhoM8BC/mcGyUz21d1wUUssWyYzH+hTBGYHzeQqVz+6oJEe5YIjL3WzC
	 rejg3qgj8LesInvmpMoUhXw7+IPbrBGajHKCYjpCqtyG7/d8TJ5LXcstvAX+apfyolQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AMH2lJBzcObPCLI+GW7wqRYpZ2EgsLMTJByAsmgthz4=;
	b=fkxAdt1BZ2wG26R+SFFgqDJcM4VhZhU6Zoq8x/a7ap7DBdqS1jaWsX3GDR4cS38Ra692
	 QR4JdJlYnoUWalJu11rtnmy/7TLrwHf7lSe5PmSnp8SHslX5KPww7yTp/VKwVJ2bGhJLQ
	 VEKvdmULsLTIQzRIrUC0Pb+5glPMnuZ81yNqFtJnT1kOApovNfnx/en0vPVNH0txh+vcn
	 GkQrsWzM02YCt7g11mkOwRnMGp9G7m+LoCKv6OmTPOIpplmaIisY7BVhuO1erYBwlHqyT
	 4Xb6f1wEj38ciJKzqHiE++TK2t1cWLZ/atIf/ymZ9HmIOKxDiWolLFmTtbzGHtYD0bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Um4V2gfP;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9E0606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 09:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C9E0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Um4V2gfP
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso2950962eec.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 01:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584983; x=1798189783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AMH2lJBzcObPCLI+GW7wqRYpZ2EgsLMTJByAsmgthz4=;
        b=Um4V2gfPSv+FJ4+bWByGE98PfGGyF6BW13XwHMJQm0JPHSVxxJVtC2WDan+5jJjDsm
         OZNkb9d3A6M0U6yPzdC2+0GSeKHEPa72JO+Jn+DRnX5wMWhmlQMK8Y9sJq0SFChekOjT
         JdxdU9/H4Lx/LDcbfeXAMzdYN8nfkGeCv4VK6mQoiZBA4np6+CtUk3CQ0B2OCjXmF5dr
         H7q29A17gDimoLOMzKp38YQRn00g7VBSOONkdxpzgenjVBcxYpyfgFzE5oRayGwnTx9f
         YqtLeNMGky6chONcP8Kgi9jnGnWiTD4XHJgE2mRSSIW8qXlUo44flZ/K2p5L7TgwSGOs
         KmLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584983; x=1798189783;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AMH2lJBzcObPCLI+GW7wqRYpZ2EgsLMTJByAsmgthz4=;
        b=JC62OP187E34NJbXnPCujPYiSVsBd0eCQQxHarbBSml8/3BtgnO0YUzhh9+F+ZZKcU
         uLo6CAFm3O5pDugFiiG8ApNMZ+ZmYeReudhRx0Fy6zMccLD4DUw/GeOQF77A8HBeaNv3
         X55g/L6tNIXiHk1Q2/pmhDa0pJQ9vm8s5DHnc7gUJWZ/L6EDZSPDa4QrZFAWleYxGuNQ
         CJV2U/ZjHNqJ+szvl+xJOq4+qr14AZu+p0LqhiuUUOWZcDu3UB24uYAu6eVkjF5bVpnZ
         vt7w2c8CZjbVrKrccQTMD569KxxfEOeO/ZZGXTLWaVsSKGu8Dat3bgI5i5xStI4qAhuQ
         4ERg==
X-Gm-Message-State: AB4q+uGmH1dxUJUN+yA+x9leOcl7yznD8pGYdU+rswD1aUOzUqOMfkwR
	5zrCSA10uw/GVhrSKz5wAdN4IHRK6HlQsoGxUjR3DQzWGX0ih18tVS04GswtIvtc
X-Gm-Gg: AZFdTZcjW2XOMBa3UaNg2KaBDEdUemy+3kSjDMKeNTUQxT1xsuUtgjfDea1jIf18rbP
	dfB6+s8z9v2yKrywX6AlpXCIXTja1KCXAe4EwSh6t+qoOsmnVfDjw45Sm7jStKagcMmT5pvefwM
	a4xL/9dwdNlWoRUH+apO/xsWf+lpV7f6CdqiHBCTqWUTX0VN8Uugs2NL0f6k4nPIfleKTGD+tJh
	6n6PikOrJBMG6FP3H3/OjVIWZDXvMEuVe+nxPg6IK2dU5s4aQQ2fE+NVNua4pFRbrJuZHhjUKKd
	6o3XFFVK5+vLxn+BWp9/Vc3WZD1jSN+qMYmbmM9hvL3C1cZGul5WGw95dDxDSNrl0QKiAhLje/T
	yUkFHr1uSSSX7lI0RnLFXo+oVnk6wYvy6o7Da/cAYkeu15tGDeVYt4YKRWwE/DYkWDggDTyOVnn
	/MKGRg3bsCLlQyB5BLvfaV56DYc2ZvLeKAlz9RcOTMma+DG+VWfIvKqMkMTTy1f5GHoU4LCuw8+
	JFfVl/VRrE8drYISsw1yaPt8Mt9LiT4CmFaHLBiy2E1iD7QfT5qmuJjWZTqNekolrTHIBNaRkvH
	0U0Qxm+4QuUME5ao8lYjqcEdG8S+9ricvJI0c3PJXTqvOQrZP3odayVOzkOkNyQ7MOOmMSDdKP1
	+UHSBhiIBlFEtDlD3
X-Received: by 2002:a05:7300:549:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38a84d610a0mr1950905eec.14.1797584983221;
        Fri, 18 Dec 2026 01:09:43 -0800 (PST)
Received: from odyssey-jamsil-ubuntu ([211.219.70.231])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm26668636eec.11.2026.12.18.01.09.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:09:42 -0800 (PST)
From: dean lee <pqzmggg@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: dean <pqzmggg@gmail.com>
Subject: [PATCH BlueZ] device: Don't remove storage of merged duplicate
Date: Fri, 18 Dec 2026 18:08:59 +0900
Message-ID: <20261218090859.369567-1-pqzmggg@gmail.com>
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

