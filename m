Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002820;
	b=JjgvDDwzLbl/3q5Sgj91iirReIHKKV5tWUXiSfrwDBhyjUwkkAq9konCnX3N3arnquzM
	 U8HXeF3rh3DuHmLsReB3x0I3YJ1nsuYb6Xc8asykww3JxajsTutlXQBdWR2O/V4fQKTdO
	 wS0b4Ui5KQWS1vx0aGx7JfamHRbLU4Hobs4aUfguGYriwiky1ybMb/V/s7eSs/Q9qaB5T
	 dO0Xqbo3EXvdA0UcbSnZ9j8Mzou1MLoy0dbOgXzpk/dGgkNTyeEhrg1gTm/XUutNzZjh3
	 ow2QtAe2sGJJY7FZpGfYRl6cRCcNIRrsBAe+5BuigSruoqy6L1zjE+8/BkXYG40O+ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002820;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=IghPC9ncSTzmc1xu0HRG6hwZaqSgXaYdii1GwUSSsvE=;
	b=ozueapcbsPpBORBkTxHGvCsr5/K3VjJDke1Z58wn6pz2sgjSfH/F9JsUbdgPiphxHyJb
	 wfrb0sZ01xHujXe4Q0dkDLoT2FRMTajwSbCgImG6vGh4YPIlAgKkaiDS9z0DSHBJk8s9c
	 WT1ve7Eq0bQGuxLfQi+mCxfAxkRxSKehhTRWYdBMhaY5Z8YyCIYiGUPS0nTzQeGH3Ogv+
	 AWuhHDljy4crH4JMdOxH6WfwNIuHUnFfo+RTOYTrsyHNqe2hd3bcbVCum/18kLXug9txM
	 Am2EPaAR+n5HDV3VSL3Xafd7qOWA8an1DLXzfNuiF1vUIydA7HGg5jgyYu/n11DeSVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=i2labs.ca;
	spf=pass smtp.mailfrom=i2labs.ca;
	dkim=pass header.d=i2labs.ca header.i=@i2labs.ca header.a=rsa-sha256 header.s=spacemail header.b=gG18Vf4X;
	arc=none smtp.remote-ip=198.54.127.64
Received: from out-zbxj-a64.jellyfish.systems (out-zbxj-a64.jellyfish.systems [198.54.127.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C24606A327
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 15:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C24606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=i2labs.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=i2labs.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=i2labs.ca header.i=@i2labs.ca header.a=rsa-sha256 header.s=spacemail header.b=gG18Vf4X
Received: from G533ZW.lan (d205-250-77-214.bchsia.telus.net [205.250.77.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmD2G6ZgMz8sWQ;
	Fri, 11 Dec 2026 15:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=i2labs.ca;
	s=spacemail; t=1797002808;
	bh=IghPC9ncSTzmc1xu0HRG6hwZaqSgXaYdii1GwUSSsvE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=gG18Vf4XdhPC6nI/e6zEE+uhY68NaA6GV692mjJGaDKUG4RPg2vkiP41RCf+d/+LK
	 NPOQLA1uyYH939pVbzgEi19bfoOzWPgKyWQ2prM8Afud9Im0eTU5ekcmh8dq1Ohwhf
	 rCRdLVIxiXjgmMf6r6kUQeLJv07Q4CcFtphQwBFUm1Ov6BlYD6P48vzGfPL8YpujY3
	 drtAYX6FIo9BxfNsa5TUrqHlIPWDzhcZwikKPD765fOmYfI69rKrkzxdajHFwoGBn0
	 3uBhvadQAYeEejRDjsBRDcBDths59pVWQSmwcFNcKBUgOIC9oa84VNfsU+wQZ9uqfW
	 snsGmllcY8Pmg==
From: Nolan Woods <nolan@i2labs.ca>
To: linux-bluetooth@vger.kernel.org
Cc: Nolan Woods <nolan@i2labs.ca>
Subject: [PATCH BlueZ 2/4] device: Complete svc callbacks on browse cancel
Date: Fri, 11 Dec 2026 22:25:18 +0700
Message-ID: <20261211152520.12191-3-nolan@i2labs.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211152520.12191-1-nolan@i2labs.ca>
References: <20261211152520.12191-1-nolan@i2labs.ca>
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
X-Envelope-From: nolan@i2labs.ca

browse_request_cancel() frees the discovery request without calling
the callbacks registered with device_wait_for_svc_complete(), and
nothing else calls them while the link stays up. A service
authorization waiting for the discovery is then never requested, e.g.
when the process that called Pair exits before the discovery is done.
For an incoming HID connection the input server keeps the connection
pending meanwhile, and refuses every other HID connection on the
adapter with "setup in progress".

Complete the callbacks with -ECANCELED, as a failed discovery does.

Fixes: 5274e6fc5091 ("core: Add device API for waiting for SDP completion")
Assisted-by: Claude:claude-opus-5-5
---
 src/device.c | 32 ++++++++++++++++++++------------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/src/device.c b/src/device.c
index 08a921c..3336b1d 100644
--- a/src/device.c
+++ b/src/device.c
@@ -876,6 +876,22 @@ static void attio_cleanup(struct btd_device *device)
 	}
 }
 
+static void svc_callbacks_complete(struct btd_device *dev, int err)
+{
+	while (dev->svc_callbacks) {
+		struct svc_callback *cb = dev->svc_callbacks->data;
+
+		if (cb->idle_id > 0)
+			g_source_remove(cb->idle_id);
+
+		cb->func(dev, err, cb->user_data);
+
+		dev->svc_callbacks = g_slist_delete_link(dev->svc_callbacks,
+							dev->svc_callbacks);
+		g_free(cb);
+	}
+}
+
 static void browse_request_cancel(struct browse_req *req)
 {
 	struct btd_device *device = req->device;
@@ -888,6 +904,9 @@ static void browse_request_cancel(struct browse_req *req)
 	attio_cleanup(device);
 
 	browse_request_free(req);
+
+	/* Nothing else completes the callbacks waiting for this discovery */
+	svc_callbacks_complete(device, -ECANCELED);
 }
 
 static void svc_dev_remove(gpointer user_data)
@@ -3298,18 +3317,7 @@ static void device_svc_resolved(struct btd_device *dev, uint8_t browse_type,
 	if (req)
 		browse_request_complete(req, browse_type, bdaddr_type, err);
 
-	while (dev->svc_callbacks) {
-		struct svc_callback *cb = dev->svc_callbacks->data;
-
-		if (cb->idle_id > 0)
-			g_source_remove(cb->idle_id);
-
-		cb->func(dev, err, cb->user_data);
-
-		dev->svc_callbacks = g_slist_delete_link(dev->svc_callbacks,
-							dev->svc_callbacks);
-		g_free(cb);
-	}
+	svc_callbacks_complete(dev, err);
 
 	btd_device_update_allowed_services(dev);
 	device_resolved_drivers(dev->adapter, dev);
-- 
2.43.0

