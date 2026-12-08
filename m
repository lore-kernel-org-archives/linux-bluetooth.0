Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731027;
	b=ZDsc6niAtYpJHciEiw3ppsLbQMVsIXbeOQAex+tJJZUr+pnM2cltDOxa5ikEb3unO+G1
	 8Dgs1P5kxX6G3cvQCwd6QyAbFO0sBQ8AVHwD65nxPsfT5/SNWp891digFmoRjUrxgeAPH
	 lLt7Vq0Ej7njpuAc8ZjWB0kiaC0qjy9jNAtL9At24cFoDQcPSIYwuMT+TVoji4EhhHxdh
	 CanbNNhAguYRok2d1GfhrWTqaSHvaQAeEC0mD6gAF70FhGgDRwGaEOGQunSAXTvGWaZry
	 4rpR58UjSEJYGmdl+yvNOzTPBDvMZ6tSpl4Luq7mppEYg2ZL7KCKC2oXITCgxNmY7Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=L9G3Tdhen9vpcufoYW31sYTCyOCQaPp+im+gQJqiEsU=;
	b=BOQXm01uytn16Mr4Q6y91taIf/5n5RHcRtJDzFzHKEon/Sc7XipJ3UMTXUZLEGr+W8Yw
	 caNTLlGD+WDqEarETq+D28iYF/xBwER09H7JwW5XJKSqPv48RP6eR2qjedy8P4Dxyws94
	 oqXFBIu+Xvt/kGLL7l8HT+j2kSLfd5nnc/xuKbC3YRqRM2r3+WvRLMmjfFzB9iEIUaOC8
	 TbRKYZtG+Ba8Rf6udgR7KyjWxq373rN5vnL/48+Jg9Yq+DFXHK5t+XrsRjg4kH71cCQrM
	 56/j+p7+oGUVOEuwrqNMHyJJg323p1yFPJkjjgj3z4ZQ1bw5SGmnzwZJY7OrtAKOTbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJK+ZHJZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67685606A33B;
	Tue,  8 Dec 2026 11:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJK+ZHJZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF4191F00A06;
	Tue,  8 Dec 2026 11:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731027;
	bh=L9G3Tdhen9vpcufoYW31sYTCyOCQaPp+im+gQJqiEsU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dJK+ZHJZ16bXFfI/NHtOJMV3gZJSkljzd1+pvYhF7+4E2oKFjG8led9hxlPBwX2V8
	 R1P38UbDfGLdSr1u8AqLTBUWhoMb59B0v9jposAla7+DDW+olhDEMUw4DZmDIWJK+8
	 FZdrJqbT69Q9wMXXpoDVOncLpbAr9qryU9gtXPaehue3MPcEBcjzxx/+JDODhcDxtQ
	 h3Tv7X8rcaCGGk1hijMwskWMAXK1WAUg0Gd7BjvZ+eNMvcDUDHNClaPwZco/SEPA45
	 ptqhidjv007wTtezR9eLd8PlyS2YH737ZQhWXuW4kcCwhWy9ISs3W38Cl+lv28Adpb
	 zB385D1/JdM0A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Jukka Rissanen <jukka.rissanen@linux.intel.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/8] Bluetooth: 6lowpan: Unlink devices without allocation in disconnect_devices()
Date: Tue,  8 Dec 2026 11:55:54 +0000
Message-ID: <20261208115641.3436920-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208115641.3436920-1-lee@kernel.org>
References: <20261208115641.3436920-1-lee@kernel.org>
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

disconnect_devices() builds a temporary snapshot of bt_6lowpan_devices
using GFP_ATOMIC allocations under rcu_read_lock(), then unregisters
each copied netdev without removing it from bt_6lowpan_devices first.
Under memory pressure devices are skipped and left registered past
module exit, and any device concurrently freed after rcu_read_unlock()
causes a use-after-free.

Pop entries directly from bt_6lowpan_devices under devices_lock while
marking them closing, wait for an RCU grace period, cancel any pending
notify_peers work, and unregister each device without allocating memory.

Fixes: 7f118253820f ("Bluetooth: 6LoWPAN: Remove network devices when unloading")
Closes: https://sashiko.dev/#/bug/linux-61d42943-839c-4826-8d50-2b5a7de79967
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto next-20261207 on top of commit b8897792d795
 - Set entry->closing = true under devices_lock and call cancel_delayed_work_sync(&entry->notify_peers) after synchronize_rcu()

 net/bluetooth/6lowpan.c | 41 +++++++++++++++--------------------------
 1 file changed, 15 insertions(+), 26 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index dce0ce724306..ed6dd85e1b4a 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -1285,38 +1285,27 @@ static const struct file_operations lowpan_control_fops = {
 
 static void disconnect_devices(void)
 {
-	struct lowpan_btle_dev *entry, *tmp, *new_dev;
-	struct list_head devices;
-
-	INIT_LIST_HEAD(&devices);
-
-	/* We make a separate list of devices because the unregister_netdev()
-	 * will call device_event() which will also want to modify the same
-	 * devices list.
-	 */
-
-	rcu_read_lock();
-
-	list_for_each_entry_rcu(entry, &bt_6lowpan_devices, list) {
-		new_dev = kmalloc_obj(*new_dev, GFP_ATOMIC);
-		if (!new_dev)
+	struct lowpan_btle_dev *entry;
+
+	for (;;) {
+		spin_lock(&devices_lock);
+		entry = list_first_entry_or_null(&bt_6lowpan_devices,
+						 struct lowpan_btle_dev, list);
+		if (entry) {
+			entry->closing = true;
+			list_del_rcu(&entry->list);
+		}
+		spin_unlock(&devices_lock);
+
+		if (!entry)
 			break;
 
-		new_dev->netdev = entry->netdev;
-		new_dev->hdev = entry->hdev;
-		INIT_LIST_HEAD(&new_dev->list);
-
-		list_add_rcu(&new_dev->list, &devices);
-	}
-
-	rcu_read_unlock();
-
-	list_for_each_entry_safe(entry, tmp, &devices, list) {
+		synchronize_rcu();
+		cancel_delayed_work_sync(&entry->notify_peers);
 		ifdown(entry->netdev);
 		BT_DBG("Unregistering netdev %s %p",
 		       entry->netdev->name, entry->netdev);
 		unregister_dev(entry);
-		kfree(entry);
 	}
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

