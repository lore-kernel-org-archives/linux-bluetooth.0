Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798898878;
	b=MbDAqL/WsqT94ri6T/ZFjV5IkVB+ZIkdQnaLlsEDWL02Ii1jtcELEFUSIxOiXwGF8AyS
	 nbOPqDzvvNfy0tWWMZRixb99qzFXjDks1QNycZdxXAspl6kiBjDjSdBsHlPEgkWomDVA+
	 hC6CKBpkBRCWftNtkx/y9oYXNaY4qIclHl64MLiQcH2ygE2EkbZz+R5Y7K7Urypb7upaD
	 lCMUKBzhhBJCgYEcXJVJY5cECf1vUiV2uNIZq+HT0ltejSQjR90qpWn/hOyrjDRm0f7RH
	 DWuuOGR3yf2qFLmcwalm0qWz1bMhTdJo6xQHyrWe6YYctW4TLb3N8qSSHrAp2416veQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898878;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jRYGUqrfzCS+YCvvi7UG6m17iocD1AEGUySvrMzA3uY=;
	b=plsgYr5D6/Ax+amFZfyvUBnEtjARvrBeMzpHODMiM3cy6rHlx5ba85ZG3FRFz1VLHJbD
	 SikscziS+LnCdJX+kPQ3VdDemuKz4T5BvTqnRr+1xCZuF+8nE610Dl0Q3pMXremU60FxR
	 dtPusLPuPLnst9GE9S3BU8HPmXApksu++JDtsoSZiT/fRzKuyYMLGt+fVYKTlbLo8bdQB
	 bbFcM72Atmx6M7Onc/KU1/tscncljXfLkoX/BIu59YiwrQm/Yloct2ovMupqpHNmdTXlp
	 Uw+vgOL94JW4KaFAaRdfagePc8RIeV82gQRaBtUdNYxPzcTgnfA7NLpfmflM7TimjXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctz6LGuq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B34F606A689;
	Sat,  2 Jan 2027 14:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctz6LGuq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798898878;
	b=dBmHb1W3jyWx5f/xiO8gmc6vL4WgFOJ1jcBKW/WyaFP0csL+5EEt5mf/WWV6f0lwUVP6
	 9yp40WVB1M2mXdemNIuuhW9MCCYwErtocpQMD86SOxOBYd6A+1BTG0NKp0MzGi8O3jM1Q
	 TEw/s2bZNJUk8MwVBMaVpjubjISsyyQDUpCMkIYyKxpdlG4P9TPbswtsE7vYnUyN6oe+k
	 Oo5B5wydDZtPZTziJhA6+1K+zYXBMTJeiT7S2t1UTn/ub6lev89tY8VUrUPHyhZeimqEr
	 mrEOVbDYg2t4aUMSdEB5U78fnvqM65yDlG0HIlLZZweh5QlOEqVxtyGc8kUk0s0yk3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798898878;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jRYGUqrfzCS+YCvvi7UG6m17iocD1AEGUySvrMzA3uY=;
	b=BOXN+1lYh4N7sb1jEmHTVtmZf/6k4yGkOcVR2XzRO5V5C+zcTpondY/gf9Awha2KpWwO
	 vRzJstcCRCfPYnuhbE9UBv2Z+wE5nATrQNaIz3CdQ5oRolbrMHf2WyfCLoeCmL7RzUayv
	 EhMlU4/kc+k2q5yfIiVDV8knLZiOdNst9BZjGaChIe+HEkmIiYB7aIDlWylDt9vdff/Fv
	 mFaE0eY2mKr+DuL4DhR6EAPJaRJ9AnX8d9k6bNNHh3iF8EaloJwX1fA17ldZsM6Wnrl3+
	 BZVgIboa2zD0lzzpr23wyLJQYF2hrLwz64HsAmU5rHsmKTvHgJ/3BhPovT9v29z7+Rg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E819C1F000C4;
	Sat,  2 Jan 2027 14:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798898878;
	bh=jRYGUqrfzCS+YCvvi7UG6m17iocD1AEGUySvrMzA3uY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ctz6LGuqVFfSugH9HlBwLv2Cga6c8x6ObSKwiVCAVuYZTSUWg+1wIRvTBL7hvO1if
	 4mTncp9TCGtYw8P/vcvabhfk40cI9rEIDC/PboFqQt0cKLgb4QCEN5QhoEA2HOYKjh
	 sfgVd3Doivd0HZDaQEu08P/EQBA9YXHxWr63b4zXukn5dKTDP58609JLALhAgxzmbT
	 kYhwDqiVCS76WlGBJ44QHLOVy3cmqIr35t4NCtAaQkAzg5V7hyNJxwlbU8HON/2GC0
	 q35jGpinszMxmKeI3Z7romrcIR1Jb1Mz+tn8dhoR36P/4T+9LDxciEMlw9BD6emnhV
	 hvebDiVB50rIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C1AC595D2;
	Sat,  2 Jan 2027 14:07:57 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 22:07:49 +0800
Subject: [PATCH 1/2] Bluetooth: hci_sync: Cache legacy scan response data
 after success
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
Message-Id: <20270102-patch-fix-bt-hci-sync-cache-after-success-v1-1-98c36d86af92@gmail.com>
References: <20270102-patch-fix-bt-hci-sync-cache-after-success-v1-0-98c36d86af92@gmail.com>
In-Reply-To: <20270102-patch-fix-bt-hci-sync-cache-after-success-v1-0-98c36d86af92@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, 
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798898875; l=1745;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=+i+213HdGn2zrhilbNrE8MR99qlpyI35lfrbPsZPoAs=;
 b=blwFRcCGWRjr5P/nnbqATecoUJVRHy/buf2pOUSvqIoEg9fyOQT7GYwOmogBfP7qG89odPI8k
 a6dqqfjkXk1BZ0Wvq3AtDlLzDDJbXX38KoismI3iiv7eq6ZiqVQYlYd
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit

From: Pavee Zheng <pavee.zheng@gmail.com>

If suspend cancels LE Set Scan Response Data or the controller returns
an error, caching the payload before sending the command makes a
subsequent retry hit the memcmp() fast path and skip the write, leaving
the controller with stale scan response data.

Update hdev->scan_rsp_data and hdev->scan_rsp_data_len only after
__hci_cmd_sync_status() succeeds, matching hci_set_adv_data_sync() and
hci_set_ext_scan_rsp_data_sync().

Fixes: cba6b758711c ("Bluetooth: hci_sync: Make use of hci_cmd_sync_queue set 2")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 net/bluetooth/hci_sync.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 1213df28abd8..284775e0ddf8 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1711,6 +1711,7 @@ static int __hci_set_scan_rsp_data_sync(struct hci_dev *hdev, u8 instance)
 {
 	struct hci_cp_le_set_scan_rsp_data cp;
 	u8 len;
+	int err;
 
 	memset(&cp, 0, sizeof(cp));
 
@@ -1726,13 +1727,16 @@ static int __hci_set_scan_rsp_data_sync(struct hci_dev *hdev, u8 instance)
 	    !memcmp(cp.data, hdev->scan_rsp_data, len))
 		return 0;
 
+	cp.length = len;
+	err = __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_SCAN_RSP_DATA,
+				    sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+	if (err)
+		return err;
+
 	memcpy(hdev->scan_rsp_data, cp.data, sizeof(cp.data));
 	hdev->scan_rsp_data_len = len;
 
-	cp.length = len;
-
-	return __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_SCAN_RSP_DATA,
-				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+	return 0;
 }
 
 int hci_update_scan_rsp_data_sync(struct hci_dev *hdev, u8 instance)

-- 
Git-157)


