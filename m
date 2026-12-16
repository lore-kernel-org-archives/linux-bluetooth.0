Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457473;
	b=pB7b/CDGCJSDcilfPbgU2HbjdVVtq88Wi1g8GYwNjpUpM0Y9Gzr2yJQVvUSXVa7DrOaY
	 kYNXwFG5IDmlcvowONUlTHpWO6u1kOjX9IZKEi1GWIOCIMFWVHdutbnlqE66VV4KMofvO
	 JvCSBK/8SItP18RLt3YgkMQamZNlLDWntZppgpfxvlco2u7JySe3izFooCd+Fxrk37RrU
	 Bjq7/ydHGJmmcQ2tKkIWRzcHizgCmuBhNviPiOTVigzSDu9oBcDIT32f/GQXMHyJU0yBD
	 XNLUHaxhYqznWPDvU/WNj3MqMljxMIbsbMFLkVy6vyUQMSkhxuc6NZKwzARgBeATyJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jpii7rR0KHvLtNZbCj8rIGlzK/XK2wRQY468JaAhPCM=;
	b=xX8CCyzMllVT9MBgif/R4yGmF7HRTkS1D8jjEhdduUcvpdWX1f/08Z2l8EEBO6RaVhuT
	 aQdr+wm1Cby72fww9+c7xxhT4nNsz/DX5qRzzW0BUnyI9mTDXv+9A7DN/0dx+iB3i7fZW
	 yMGTBspAmYFx2y1AvmFk1sE7WQecOeYGcF5YCnLqKcrry+1GmUmuNuBArPSqjPYU48LuL
	 DQZUWm+ipxnpv7PfWtc0hnQ1U5KYARsBUQGBWs6k1+IQaejoQpGUngSMlT5YbdkzU77SN
	 Y/5On2jPgEEftWS83wOfZ8nmC9iz98UpzMdbw9fvtmb38pqA/AzDgPtg/ABra4bi4fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0+hH+VI;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C6C606A689
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 21:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C6C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0+hH+VI
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a2dca7d39so43842eec.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457470; x=1798062270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpii7rR0KHvLtNZbCj8rIGlzK/XK2wRQY468JaAhPCM=;
        b=h0+hH+VIw0CZSdKP6RRyPaSyUfXie/Ex+u9u/mxFFSaw9oplVK5Cuq1a28dMNpELn6
         a1upBPPnYaQdfm+S4apxajSKaYBAdsmQTQJY/j9UxC7maPKvTfLdFtAYUSPRN9MYZkWw
         rnJeLTXIhhGcbiJjz1JQ1IQ6yJPuE0EQxGctf/acnRSUVhnazyshMd7Ims5xjrFnbhni
         4UjiB1a/z89b07btBiSCL7L40+Wu5xCWPdvR1Jpp5MmeMpYKUZdmn0GXKKyEvNCy3pff
         N5q9xx4nyshm/0H983YauOTWnJR/trTjUNWplEwAvHckgypHmcruuexYM9AO05LnThAV
         cqsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457470; x=1798062270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpii7rR0KHvLtNZbCj8rIGlzK/XK2wRQY468JaAhPCM=;
        b=XtTO7QiOkgRoAv6os9pcsoOqaiuYhVUcS4c9bT96xEqx0/evujQ8PqyHyK3/tobaRx
         897vez9cmeRLgq6f0UHAbawns8149Is5CMvEWaebq4BbQ/i+nsQQIqVfoIHtS4x4y+av
         zvWmNj4WUCUa1AYjS7EhDw949kPDX3HBjj8bHUJGZLe6q607PQPcM5nw4CcNV530HbrT
         1jh9e3KuWrOofiqhbqONrrMKaTNsJwohevtx7bCV0S0Cy2p56Vkj7ybzxd2prAWLan8s
         p2bxqHqTqMM5VyhcC3eTG+Tpd7aGVIlIEE9BfdKLLJE00smuwtmKf6S9hc+bt//H7Fno
         NcmQ==
X-Gm-Message-State: AB4q+uEeWptWrFIGK6wwE3DQG8cMiFTKzmy+NzFAVKkDmvMqhNCf1meT
	++fllyufxjtaYU9sVbkAfuaIxAoSWVqO7twoBnvo+QTSkZGvH+CLcA1j93a5UWHd
X-Gm-Gg: AZFdTZeZNfRPZiYJ5GAo4EgY4XD1pYLfq+SKgZgT+QJ2RZqWZn1P+6hK5rHU/8JiOdv
	5mm+6v+ySnrB7fPhPH0G9pOZgmI4m38ExhkBXK0dUJylkUc/mpJmT94XOeEqDouyOJONLhQ30qf
	4zLZDiTYUmfgDeHfXuHACkItQd9CDZ4mfK7pqeXhi5cmdsOjgW+TrmIGkTsphlHbupiMG9+HzMw
	tgZKOGxq4cQ9rAWY/0rFb+Y5ekE8D3zOKyDVovjBNgt0V27bBonsa1tgZyeXGPMxMy7/t4ik5ns
	NCuqv58kxYfzqkwz6+ljMmbAPwYQCNsfqwcAzbDv5bjD0t0z3AS41VmwxYaSieJ5IxkLM+tNOXU
	b7vbRo57DREntSmRnKOtDhvxrmcq4wj5/a6Mo32tJC2X0sifzVyrEgqWI9GAshh5bZYrRKen2eq
	NJ4ULmMZF25TiLyxrIo57XYs8XCpMewkJtyGkwwuyH7IpyVGHifHffcR+n4dxiuRlQeGF22gjP3
	3+d0VJ6Qs8ISe5s0BvOO7cWCSHwexkUXafaA0z+EdZz0X9Jv2TJ/+tb19pTVvawwbjFSsfOzsQo
	RiyoibW/BEf/PY601ictgBwIKFMwXf+XhazOcdZg7kO6Q2zUYvsxqNfjh0gMliZukrw=
X-Received: by 2002:a05:7300:4341:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a577f1768mr3964492eec.30.1797457469490;
        Wed, 16 Dec 2026 13:44:29 -0800 (PST)
Received: from Notebook35 ([201.37.177.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm14542441eec.11.2026.12.16.13.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:44:28 -0800 (PST)
From: Diego Francio <dfrancio@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	Diego Francio <dfrancio@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] Bluetooth: Add HCI_QUIRK_BROKEN_LL_PRIVACY
Date: Wed, 16 Dec 2026 18:44:19 -0300
Message-ID: <20261216214420.339615-2-dfrancio@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216214420.339615-1-dfrancio@gmail.com>
References: <20261216214420.339615-1-dfrancio@gmail.com>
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

Some controllers report LL Privacy support in their LE features, but
their firmware crashes, or does not resolve addresses, once the
resolving list is programmed.

Add a quirk that makes ll_privacy_capable() return false for these
controllers, so that the resolving list and the related commands are
never used, mirroring what le_coded_capable() does for
HCI_QUIRK_BROKEN_LE_CODED.

The resolving list read and clear commands and the RPA timeout command
sent during controller init are now also gated on ll_privacy_capable(),
so a controller with this quirk does not receive them either. This also
skips them on controllers that support these commands but do not report
the LL Privacy feature. Address resolution is never enabled on those
controllers, so the commands had no effect there.

Fixes: e209e5ccc5ac ("Bluetooth: MGMT: Mark LL Privacy as stable")
Cc: stable@vger.kernel.org # 6.14+
Signed-off-by: Diego Francio <dfrancio@gmail.com>
---
 include/net/bluetooth/hci.h      | 8 ++++++++
 include/net/bluetooth/hci_core.h | 3 ++-
 net/bluetooth/hci_sync.c         | 6 +++---
 3 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index 50ba26f77..a189f264d 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -392,6 +392,14 @@ enum {
 	 */
 	HCI_QUIRK_BROKEN_READ_PAGE_SCAN_TYPE,
 
+	/*
+	 * When this quirk is set, ll_privacy_capable() returns false even if the
+	 * controller reports LL Privacy support. Use it for controllers whose
+	 * firmware crashes, or does not resolve addresses, once the resolving
+	 * list is programmed.
+	 */
+	HCI_QUIRK_BROKEN_LL_PRIVACY,
+
 	__HCI_NUM_QUIRKS,
 };
 
diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 41070da03..c3acafaae 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -2113,7 +2113,8 @@ void hci_conn_del_sysfs(struct hci_conn *conn);
 #define scan_coded(dev) (((dev)->le_tx_def_phys & HCI_LE_SET_PHY_CODED) || \
 			 ((dev)->le_rx_def_phys & HCI_LE_SET_PHY_CODED))
 
-#define ll_privacy_capable(dev) ((dev)->le_features[0] & HCI_LE_LL_PRIVACY)
+#define ll_privacy_capable(dev) (((dev)->le_features[0] & HCI_LE_LL_PRIVACY) && \
+				 !hci_test_quirk((dev), HCI_QUIRK_BROKEN_LL_PRIVACY))
 #define ll_privacy_enabled(dev) (le_enabled(dev) && ll_privacy_capable(dev))
 
 #define privacy_mode_capable(dev) (ll_privacy_capable(dev) && \
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 56eb51032..2f0999d42 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -5080,7 +5080,7 @@ static int hci_le_read_accept_list_size_sync(struct hci_dev *hdev)
 /* Read LE Resolving List Size */
 static int hci_le_read_resolv_list_size_sync(struct hci_dev *hdev)
 {
-	if (!(hdev->commands[34] & 0x40))
+	if (!ll_privacy_capable(hdev) || !(hdev->commands[34] & 0x40))
 		return 0;
 
 	return __hci_cmd_sync_status(hdev, HCI_OP_LE_READ_RESOLV_LIST_SIZE,
@@ -5090,7 +5090,7 @@ static int hci_le_read_resolv_list_size_sync(struct hci_dev *hdev)
 /* Clear LE Resolving List */
 static int hci_le_clear_resolv_list_sync(struct hci_dev *hdev)
 {
-	if (!(hdev->commands[34] & 0x20))
+	if (!ll_privacy_capable(hdev) || !(hdev->commands[34] & 0x20))
 		return 0;
 
 	return __hci_cmd_sync_status(hdev, HCI_OP_LE_CLEAR_RESOLV_LIST, 0, NULL,
@@ -5102,7 +5102,7 @@ static int hci_le_set_rpa_timeout_sync(struct hci_dev *hdev)
 {
 	__le16 timeout = cpu_to_le16(hdev->rpa_timeout);
 
-	if (!(hdev->commands[35] & 0x04) ||
+	if (!ll_privacy_capable(hdev) || !(hdev->commands[35] & 0x04) ||
 	    hci_test_quirk(hdev, HCI_QUIRK_BROKEN_SET_RPA_TIMEOUT))
 		return 0;
 
-- 
2.53.0

