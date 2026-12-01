Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154802;
	b=gADi5GXZ6TeZfs1OIPUCdT/795iUF9UDRs8KPzgyTWtF4obcRmWbysmWJKW95jb6/e68
	 RbThJVJ3kGlwBcTbjGsWcloT7rSp3bw3nKH5eUDNV9/pCGJMQp9XjvhyCSzDY3pFRiiL4
	 Z9GIANBmua5Qp/nnPfc4P+5Y4eKYvAAJyYgpGfwbtojGHsc9SD/eLrAi37NrglGtyIJdm
	 22lpiGqSUhtCs2S0zGVRJXxofPVem4RYkEizu/IPWMCuN8C388yv41F4dEjRDggRHtVLC
	 6090NtgUpx8b78zxdbSOirJBZ6zO6CCZPjSGqFoj3W8jGs2nTQKw7nN9hhHJq/HnRzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K1w+KrIqFTT0v7ZWv3/2BCSQJRFrNh1/mY/QKu0ij3M=;
	b=CHAuGkN6rjnzih5ZW1H2wjCWm9FSA5sC1q380mnlfLxo6MwhQIvGXHYR4vt/FFZ7c7hW
	 55eslBJAq7S7iGitbrPVrCtxnzGRvSdA32d8HtcjqFshtUI0EIBDHZTbDg5gGmb1ZKrcj
	 aOjbVWNtTkIMOex6gVFo16jSoz7335ABYCAWCsiLnmVSjlcm924bm/AST3AZ42dcPCJys
	 xZ+myB+F8i4zmGlEUmjaVU5+5qXlPafGlLOo3ZZQAF9JaiNFDkJkuGg8CxQwmkqb39C3N
	 BxhAvxtI9u18ODQUTHT2Hls6kg04R7cCWO9NZ/4d8Z0d8xQNv8VybYNbVXpBujItiSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=dn3FSHIk;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38ABD606A32C
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38ABD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=dn3FSHIk
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a42b34e930so10811628f8f.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154800; x=1796759600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1w+KrIqFTT0v7ZWv3/2BCSQJRFrNh1/mY/QKu0ij3M=;
        b=dn3FSHIkfn0ZXWNdSnzRwF2PXMKaPa4S05phLb+F6lQSn+Lf3jy9WO9I8bUilzKm7O
         VitNc7Z36b/Ydd8bkpREZ7DPho8RlPJw9cgPXiVancnAgAl30hQhmR6GrKLPbOoKGgzB
         uUnvSTRQxqlK9DZ3LPY5lLkfBVQqJfdjNs7KE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154800; x=1796759600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K1w+KrIqFTT0v7ZWv3/2BCSQJRFrNh1/mY/QKu0ij3M=;
        b=IL/ocjDPvjRfbobXGkRo0QaT1aIjgErxinygT3olChbHJWHWqOVhGpHKOFSGP/0/tc
         Ty5KCxW27zfPFNqWEMLjd/nLS0B+beaMq2eTR0y7X4UJmkzIXCgK8b8Yn02VvVQCTBkj
         mc3ekiVRa9q4Y8A1gJimblNpnrGSfPxmuN91+4mcRKn4ku3VClp1x1AGTLhedny60CQz
         XEW/Ib3XjaS2f6dr3+XbgRk6xFpsAv77H3lw6eAuf5ktwZbS0EuNeV/3OzWWD431wZDg
         Lq7KXCB5fY5HHINCeObABhJflheB9HGXA3yvra0MXZgQ06oy8Aj7DkGbw7IZtRylMOGW
         Ix+Q==
X-Gm-Message-State: APuU4Z+9D/gbSHdynKRgvVKH4lI7REzmrKUF3K/6AZrb7lo3EqR2OZrV
	L1DrAwAP0rC4iOwodKPJPHY6cRn3epcE71nJtT7ILprHe1bwY51uWb9YeYt3mRcq3RpbnhlKRW+
	JycEM
X-Gm-Gg: AZFdTZemaYmJ0ODiJaxSSX2G1OBvkiqEUf1ZUX74pjh0z1A2PZy8nqP9QSbLtRI1UEH
	qyw3zfKOs7C9fvhBmLWfUxNnMv/ffWj5KuaCzSDGEG8w7muoKUmgglmec5/np6NmQmyFpsUFoeg
	T96oMFliXLk35hpZx5oGtnui0+XmqhLs5HKGnW17yiKJulYkymcEzR5eyLogECOzp2cR7LwBVzX
	seDldRxh3LUkFIttk3ZVYA7rnerMZ1E2g5LzhxnIaz3lGn0HhmpnpHqtL6mXGQFK2KJbRbGqcJh
	41aWf6SY5fMdXx3gwA8O7dDGCBRSBj+TE6/eLl9z8Sq5QYUxLIfYZj4XaPajcCK6fEbUFWZTzmi
	9vMwBiEw/t6Moys312N/oId45ZB17+oSR0lXR19Ph88O/560CzN5bButRVGy9LaFKGMe1zxGV60
	TpG92OhWpPbOPJp9vqmVGYZkFWdLfQAi1KcuUnJA0IXjDpsvdD6fUUcVgAF0JrzKbGGbQgS1yNx
	Zhg1ig/8IXTU9CoO5HLCmTpeRUJfQZ17sSH6++N5pKCB+dF/e5cI9ScaBsy9Q8aqd8bzg7eN3Cc
	FSvFUaZ7AUStNqUCCg5WtNTqCX5MWlIDEcQK+hktMNHigrikgvKlIZi3DrtzrjAnNA==
X-Received: by 2002:a5d:6f07:0:b0:48f:fcac:a5e2 with SMTP id ffacd0b85a97d-4abb47b243dmr70498092f8f.38.1796154800572;
        Tue, 01 Dec 2026 11:53:20 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm71343451f8f.49.2026.12.01.11.53.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:53:20 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 4/9] device: Don't resolve services on GATT over BR/EDR
Date: Tue,  1 Dec 2026 20:53:08 +0100
Message-ID: <20261201195313.3564498-5-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201195313.3564498-1-simon.mikuda@streamunlimited.com>
References: <20261201195313.3564498-1-simon.mikuda@streamunlimited.com>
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

When GATT discovery over BR/EDR completes, gatt_client_ready_cb() calls
device_svc_resolved() for device->bdaddr_type. For a BR/EDR device this
marks the bearer resolved and runs the device_wait_for_svc_complete()
callbacks while SDP may still be running, so they find none of the
device's profiles. For a device with an LE address type it resolves the
LE bearer instead. iOS opens ATT over BR/EDR right after pairing.

Over BR/EDR, leave resolving the services to SDP.

Fixes: 4b5bb941c380 ("core/device: Use shared/gatt-client for GATT")
Assisted-by: Claude:claude-opus-5-5
---
 src/device.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/src/device.c b/src/device.c
index 288ae92fd..b1e7a35c6 100644
--- a/src/device.c
+++ b/src/device.c
@@ -6430,12 +6430,15 @@ static void gatt_client_ready_cb(bool success, uint8_t att_ecode,
 								void *user_data)
 {
 	struct btd_device *device = user_data;
+	bool bredr = bt_att_get_link_type(device->att) == BT_ATT_BREDR;
 
 	DBG("status: %s, error: %u", success ? "success" : "failed", att_ecode);
 
+	/* Over BR/EDR, SDP resolves the services of the bearer */
 	if (!success) {
-		device_svc_resolved(device, BROWSE_GATT, device->bdaddr_type,
-									-EIO);
+		if (!bredr)
+			device_svc_resolved(device, BROWSE_GATT,
+						device->bdaddr_type, -EIO);
 		return;
 	}
 
@@ -6443,7 +6446,9 @@ static void gatt_client_ready_cb(bool success, uint8_t att_ecode,
 
 	btd_gatt_client_ready(device->client_dbus);
 
-	device_svc_resolved(device, BROWSE_GATT, device->bdaddr_type, 0);
+	if (!bredr)
+		device_svc_resolved(device, BROWSE_GATT, device->bdaddr_type,
+									0);
 
 	store_gatt_db(device);
 }
-- 
2.43.0

