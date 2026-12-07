Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658590;
	b=yjak3x7RoreUkPGbK0MRKVBmv09fjyCE4YCPFb0Bk3met2nH6lhUQDUsVuTZVU68iWt4
	 UiUz6+/qoe5Zn7Fr5mim+c1HYbR5D6ZZZDJRvhKdR8C32Dj9BH93WeeB7Bts9wyw5JV2K
	 j9nLIobmmZ/fRTtKefnHL14OLZE7BjNlj5kQJRERb4jsI8rEItBPuBdn7Ui5AK+858/a6
	 S42ZQ4g5PgsV4XPCdO7lL3eohKnejcDO1j53l/mysr7PMf7XfuPAfnjJAA+5EQ4c5PvC3
	 g34le3BKwCG2xdkR8rTM8h0s2CdgURAgZmW+P4HMetwBMsldkaah/GJj8Nez3Y10jKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MzEv58gtYCCHGPYNnbxWZ9X9vWiPuIRaTx92YlF3VG4=;
	b=2J5Xs6gFZsFcF9pc/Stx03Qg1g+TdISzQmfFrP0e2CQK+JKma8gfm2pXYJEE7rKNsSXY
	 ksMHO3PRkv/JlKfw8h0a4B7r4MeU9a6hZ/dO6pwI9m6Y4rNjDPxYP3/pdI65u2sk9TEXm
	 NdN6pBF5HjM/GPR+nwA9iG6cCyLhpiSsTXWMuLG0jrVBsXevvC88jaaFdBIZzwql4CS+h
	 dvnbM/21jpxeAcLrF7RCrz98jkVKg+qAXNVuSgyQ7NevaTWj7NdXWZZlfUQTtY0Msq5qN
	 WEvwKpFhsyHR33NxDwlRVCxL8D62M6OQ4zyYnAl8hDa40Vt05McFaHgrGxXJhSAUjOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mlO3N/Lp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB35606A322;
	Mon,  7 Dec 2026 15:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlO3N/Lp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35A1F1F00A15;
	Mon,  7 Dec 2026 15:49:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658590;
	bh=MzEv58gtYCCHGPYNnbxWZ9X9vWiPuIRaTx92YlF3VG4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mlO3N/LpiQb3fji+RTQ1KW3gvNPkAxpEMqkViBIo7BwY1dSxF46ZYzWqiivEvleWk
	 o/n0dhP8SuWI0ZLERKxJohBppoVoAfsSZd7Iy1lwiaEuE8GBc6UbG04ucMMDOu051i
	 s4X/8FWrbtXvlE71Ot83Ai+tGdQFcIQDDjVZdocOz01ZS2fdfq7UKgCbLeVw3wqiyP
	 V1QoODkGgJBHfBDgyfQAXxZrePLAbRb+HDtd6DgEnitPDYDy0CEyY/K5Ev/jDk1NXl
	 HKpSHrla4SogrWDEBV16ZOLS+vC9PDnm4gn2SGUA6JELlkqVHtRw2ezE0JMH66W64d
	 juSWDJvbSv/HA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Jukka Rissanen <jukka.rissanen@linux.intel.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 05/10] Bluetooth: 6lowpan: Unlink devices without allocation in disconnect_devices()
Date: Mon,  7 Dec 2026 15:48:26 +0000
Message-ID: <20261207154915.2417-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207154915.2417-1-lee@kernel.org>
References: <20261207154915.2417-1-lee@kernel.org>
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

Pop and unlink entries directly from bt_6lowpan_devices under
devices_lock, wait for an RCU grace period, and unregister each device
without allocating memory.

Fixes: 7f118253820f ("Bluetooth: 6LoWPAN: Remove network devices when unloading")
Closes: https://sashiko.dev/#/bug/linux-61d42943-839c-4826-8d50-2b5a7de79967
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 net/bluetooth/6lowpan.c | 34 ++++++++++------------------------
 1 file changed, 10 insertions(+), 24 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index 613bfe0dcd47..ab8b301e2809 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -1259,38 +1259,24 @@ static const struct file_operations lowpan_control_fops = {
 
 static void disconnect_devices(void)
 {
-	struct lowpan_btle_dev *entry, *tmp, *new_dev;
-	struct list_head devices;
+	struct lowpan_btle_dev *entry;
 
-	INIT_LIST_HEAD(&devices);
+	for (;;) {
+		spin_lock(&devices_lock);
+		entry = list_first_entry_or_null(&bt_6lowpan_devices,
+						 struct lowpan_btle_dev, list);
+		if (entry)
+			list_del_rcu(&entry->list);
+		spin_unlock(&devices_lock);
 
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
 		ifdown(entry->netdev);
 		BT_DBG("Unregistering netdev %s %p",
 		       entry->netdev->name, entry->netdev);
 		unregister_dev(entry);
-		kfree(entry);
 	}
 }
 
-- 
2.56.1.915.g69d5ec7298-goog

