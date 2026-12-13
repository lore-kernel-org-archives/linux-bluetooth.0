Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150795;
	b=hpD2lkuKquJRVLwCNNePQqJ3mj5PVStCCoXGFs4zZ850dAxzBKFFLv/zAWjTfWi/JwHv
	 lvG6Y6Sr0vmNrySqX4wU93HBUFNnPBbmP2HngFAT/jnnVKSaPXbTZmozFvxCCE4B76sVC
	 QwJHOoLnNnH3SADnlkFM9zxZRCrrrrc+MgWWk0+d66EBvdF7L+mxPO3bZSB6xchMgwpbT
	 wXeOU30KMDSMoT+2wWJXd01AEdYRMq5upzz3TYJ6B9buVYrGmJjAarjUwFpOvNQkj1Lze
	 JWVNq6ZvAbClwZIM95c22YJQ3AKLnQoDjQ/vY+1MMMPNDXrpVd5Pi/hcVkd/TKs1Fmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150795;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YqHFGjiOy4QXudT64KK4vYZMIwseZFsUTPxolVF5P8g=;
	b=zxY388PDJ5+Px/dZ85QhkCFotOz2nmA7qyeP1OYOeOPukJvsaPvs03FYGoZrjUj7OI07
	 nxY4QDwjrNPm/R06kYnnr0UUuN3rWPBVi0yb6+2YhFXeTVko9BNH5dwiGYeDJ/E0mrvrO
	 Xqop00qwQ5dOgjvUECDBmocPbAB++lnjBRQOgDChA7pxo42PpLA0x96j0NVLz15D2SKoQ
	 l+l2b6rGtUGYmoI3dsXYcoJ3Muxrw6JmdMRQJ4jMTz9e4YaOE+XCiwdqx551XYfZNXnzE
	 PyWVM5qT+xgzABhnDARxaKh+ln2ImtcZK8POZCKY8rXPg+HYj2e7Pq5cGHFs5Wa/ufQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuwtsJzx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EB060A2607;
	Sun, 13 Dec 2026 08:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuwtsJzx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150795;
	b=w1DqxXPECRueVsz7/G4oWzPKpcPasxWKQSMQkLPGSPoDl3ReMHJatvpoMKkYxTEi2GjT
	 mPBJFADy/LTcLsyFUYw+q9+9kR7FHzRhYZ5HK+XdTleEWxHMhqOAQcY1PYwafTfvWRpHR
	 13aIcLNsij5KvBCXXq3r4aOm07zXeGptfl97BucMxr/hXEkkZ14rdXqtrjDOD7tPoKIf7
	 bS4Na6snMmrZbtmryb6CdXi+XoDn+TrLXVVomzu+R56kUwOur9GYeaKJ2I1dS5IFLP4bA
	 Zs3ElzuL0CFiicjT4faqRbnTxvKZUCzUCHtmU1MfU0U8usXaefMQzHfNzEt5N6fIViQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150795;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YqHFGjiOy4QXudT64KK4vYZMIwseZFsUTPxolVF5P8g=;
	b=OrfurG3yS5E6oo6oDcc6L3OzYf+xcG1omYJqktTuE39zRsVWwc6K4dXl13QjBp7Jiksp
	 4rRwTV3kdoqgkw5jSbzB+qQ9R/ei4w9xyztQ2nuWn43bdnAHnYdCsqIwW6ouNSJBBhnaV
	 QtaCe0DF7bmode75hFZuGB267bHR65QTxcOsq5Ly6W/YlxM0Y9ArSWOEb24eM5FfyeDuk
	 Oa2kiJnTENmIRkV1JWNUmydZZ7AapG05KXj3wyyrkE3qSj8jC2z1dJb3pw4FRIKziY/Zt
	 mskN7cF9DaOrEEzu7I0SfKNDVZZ0d1xt6FCjWGTaOXaEGyD17wcl450e20JOpa+MyQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 32D951F0156B;
	Sun, 13 Dec 2026 08:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150795;
	bh=YqHFGjiOy4QXudT64KK4vYZMIwseZFsUTPxolVF5P8g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=LuwtsJzxegw9Uyb011Mib3bodTsfp5soG6vZSACJPOVn6rdbgFmCsGE7xwDrIdL2B
	 5UmiP+KQMMgUB6f8qSreyry28ek1oW7S2RdPY1qBwai+RPiCFtx853r2ojDn5IS5qE
	 JG9qBJfoIO4GcwMxrQYUrYOy5GtqRHC0Z3htFz8YrcKwSvsyL9sLqgI74W0rFJIF/w
	 ogqWe16Li2pQ6bqxicSm2hOH94C5uHIG2m7D4tDeYc1RLjtp1P02IUBkOBgzW1p1IS
	 AhT72sfkCxkLuiXnF1RjbcGUaQ5ychFamvlzQpHO6zMPa5oZ4D3mYag5Fqk1DFQQ+z
	 me1ohAYzCj99w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B356953245;
	Sun, 13 Dec 2026 08:33:13 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:13 +0530
Subject: [PATCH] Bluetooth: hci_sync: Check the command support of Read
 Sync Train Params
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
Message-Id: <20261213-aries-hci-sync-v1-1-1f5db1ab4b48@yahoo.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3USQct2M5Ezd4sq8ZF2TFPPENItEUyMjA2MloKaCotS0zAqwgdG
 xEH5xaVJWanIJyBSl2loAQ9KiW3IAAAA=
X-Change-ID: 20261213-aries-hci-sync-4d7af8a52203
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150792; l=1660;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=K1UMCOJIdDsmIIKc66l73DiK2nEw8zsffPqysX4q4IY=;
 b=UhYzR0l4JDDIgC6Tm4zKs0S+0EomZkhuy6tKSdR6qjgmwqW7HSA6fmt6OXFZeHCcq86jbCwzX
 OP6FDe4kOLVAkVkJtDOdxRfDBuc1TzlmRpi49pmLcjZB8Yblfsj0xtK
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

HCI_OP_READ_SYNC_TRAIN_PARAMS is sent whenever the controller reports
the Synchronization Train LMP feature. Some controllers, such as the
one of the MediaTek MT6983 connectivity subsystem, report the feature
but not the command, and fail it: the initialization then fails and the
controller can't be used.

Also check the Supported Commands bit of the command (octet 31, bit 7),
as done for the other optional commands.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
The Bluetooth controller of the MediaTek MT6983 connectivity subsystem
reports the Synchronization Train feature but not the command, and fails
it, which fails the initialization.

I used an LLM-based coding assistant to help write and split this patch.
I reviewed every change and tested it on the OnePlus Pad.
---
 net/bluetooth/hci_sync.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44713..56eb51032f3f 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -5554,7 +5554,7 @@ static int hci_get_mws_transport_config_sync(struct hci_dev *hdev)
 /* Check for Synchronization Train support */
 static int hci_read_sync_train_params_sync(struct hci_dev *hdev)
 {
-	if (!lmp_sync_train_capable(hdev))
+	if (!lmp_sync_train_capable(hdev) || !(hdev->commands[31] & 0x80))
 		return 0;
 
 	return __hci_cmd_sync_status(hdev, HCI_OP_READ_SYNC_TRAIN_PARAMS,

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-hci-sync-4d7af8a52203

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


