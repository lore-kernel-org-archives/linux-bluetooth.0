Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816490;
	b=wY3ld/wZmPGbEDbrcPm+UjX9zCm85oo19hCCDMM8LsJsAVnq+V3HrrQan/DdEnubS+Ad
	 FIOXAZXABf7mqrl2z9MDIMVcO2qEy01121CY1G6RZWw1W/W2RCdZyW11BimMzzQIe0R+X
	 QkyxbCXE/MS5VwfUKK1635z4ZK0uI/EwpPipmxv2+O17pj2y1VZg6+nVDq7XPiU4G065f
	 RjB7+4O4/RAuM1mIqEx1gqZ4aQpVD8jDp+SMZrX4zPD9JdPLCpAVgpmWyUmAGpx5jXvl7
	 /NeNAcpSdZvOPRYvdpNZJNSsIPrBgkkuFRSfCrztTebo88g0Wa7fQIgAgsCsEk8QCpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CoA0ZSk97sfmvuf/a2VF/4T6XqcsNcTmnfvY4Hx9YDw=;
	b=cFGMUWk/kFx/8l3tSbkdrdwfMttcUd2ccbqM7z40KULHrsS3ED9bHMPUpt622lZNOrtn
	 MZghFiJhnFZHztxIaIHTwRmf9TDJiIoVZGe9jfS4n/Rrng4pMe5h1Os0BqnSVPlX6EtHY
	 sggJ+WZUIu2fuUguWRSu9uLcL9Jsr5blIFDDJBcvllrWGmQtCRB3vk6Q9CWlHDph3BD1H
	 VQrHBUFPIOp9cmMSwuRUV+cXDfzkNsqhZNzw1CXFJMs6QJGPTKced2LcZFeRO7FugkVxq
	 v0PhkUbtSN2EZAcjNlMwJOpkOXmglIe5JCtHmge7weAbrBvMUGbXhZY7+rn795yR4pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCYDwvTn;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBDA606A32F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 11:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBBDA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCYDwvTn
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba5e1b9f9so182485e9.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 03:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816488; x=1797421288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CoA0ZSk97sfmvuf/a2VF/4T6XqcsNcTmnfvY4Hx9YDw=;
        b=BCYDwvTnpnHYmH65Dg82ykkTu4YeIpWiqpL/r9vGKAhlSFDYE4Wr42M6nhNdJjWCEB
         MaORmnNDVLOKHJ3Gm/8NGLwg6eRNQhGH3Mt2XG0ruqGV4g8jNm/LaV4aSAUw3VIzZ2SN
         EvwVEZV0aMhLsxZ3DlcylnXQFKmqERQ+70DyDBr3QR/Zt8iAxaOYdxL/o+86+L4I1Ge7
         gx58ASjyevQP/hD2kq9so7EdlfYMSxXDw07VdLpBhWggQHw2UdBAzgLEZ7LDSdrJWUbW
         LcPo/zKizFRbi/9gRBxMD2j33V5yXOgsWXs5vZSh5CHCVKhSTziHnKChHu8cJFFR795u
         3i2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816488; x=1797421288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CoA0ZSk97sfmvuf/a2VF/4T6XqcsNcTmnfvY4Hx9YDw=;
        b=skJPrGOMTytz1yFVEbZpLGVWuhTejLrjRRc9qytXWybQ1VJ7DOfUJaU4OkreB5Z8dS
         AWkMuA8nyN3oPWDyvWxadsI/IH3Fqo367mB9sIBCNyFE7Cs40OxsGPytKsLFifhTeOID
         xq1bhfzKBK1WxGUOrILmjdDmQYnawECCIIU09WmJPEQoEKuvaQwhy0QRGoch0BTqgFt4
         e4AmYDbq6O0bA9TdXaPvMofOqSrWr/OWN7rzQPsmI5LYknX4cNrJO8iu60TRadaOdi2t
         ofILCoXbbQ9O98gioRmWvMbwlyLjSLvQsbgLYGTla1x/J4ud21Kd2LP8tfu8uQ0uBRHf
         i6UA==
X-Gm-Message-State: APuU4Z+MXJvlJpVVmSRtvGJiDN14JQzqG84tIjnRSEcNzNHjicTD6tAJ
	CbV4/NCte9wHNUUk68e72gOOP5UV3Cj5LoAL+/lTTsmDXpkETu1qqcYck2r6SbJS
X-Gm-Gg: AZFdTZddFmEQNkJ18QzzBoDn1VfO4J9cGkSsoDRIXDfDbRBP0uFSKZQlF7EcK4KSFtn
	97u1hPeBskfHMUwb9ldpWLCKnUtNBf84+Os/FtHTC2ClOOBDpTNHHBZ2iVyHAYysbFbQ0mUBWtX
	VbsvCDnD0Bn2/Mq8Wkcxx1SiAb0uSEF9ZHLKT3Im4gPdlIWT2C75KhOX4TP1Dmh2lffMbvODvfK
	BEy3cYcYdmDa6d5CKbT3KHZ78Mo4vd9iJ+lMyV8NiTYoPr0rNtZEE8kiLSsLCVmgVw15GYr8ZCG
	YPLDtGxacnZr1NvknoVTL0inuNgBDJDFGA+Q9ZRTGnOgJ4tBReYfR7YDXWVNXUzqcC4GaXY6w4w
	Bi+AXCf3BAEtEg6phGMsXcZUo0xX5pWT7Srq1fqKHn7FbO3jC+FXhnV1EXMOmjRPch/7JUpjHwE
	TH9Gn5yVXOa0ng+PN3ltoYxynCytcWt3VMVZnrAIPvlQ17I3mpQocypDillO0IevYgzidAs6Eg2
	2MroOWbzJedl99GrBEQQtr36oijrhhpL208qEf2z9S7glcAaCiLkGkorY7YftIlRXLI5lmYh3jg
	Q0yWfWSNWA+XJrVh1N3o/e6PMIkTInx9MBYSKNqFpPPxcjMEonuwVg==
X-Received: by 2002:a05:600c:6a9a:b0:4bb:7ad9:301f with SMTP id 5b1f17b1804b1-4bc0ef1e240mr30916425e9.2.1796816488098;
        Wed, 09 Dec 2026 03:41:28 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c21:9035:1c71:6374:8d37:f532])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0edc1e66sm25383605e9.1.2026.12.09.03.41.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:41:27 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v6 2/6] Bluetooth: hci_sync: Disable PA before power off clears the sets
Date: Wed,  9 Dec 2026 12:41:15 +0100
Message-ID: <20261209114119.418767-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209114119.418767-1-rolandschober1968@gmail.com>
References: <20261209114119.418767-1-rolandschober1968@gmail.com>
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

The controller answers LE Clear Advertising Sets with Command Disallowed
while periodic advertising is enabled on a set (Core specification,
Vol 4, Part E, 7.8.60). hci_power_off_sync() clears the advertising
sets before the connections are terminated. A BIG is the one user of
periodic advertising so far: while one runs the command fails, and the
power off with it:

  Bluetooth: hci0: Opcode 0x203d failed: -16

  # btmgmt power off
  Set Powered for hci0 failed with status 0x0a (Busy)

The BlueZ emulator accepts the command in that state, which is why no
tester shows it. With the emulator following the specification [1] the
BAP broadcast cases of test-functional fail, as the controller is power
cycled between two cases.

Disable the periodic advertising of all instances before the sets are
cleared at power off. If that fails for an instance the power off goes
on and the result of LE Clear Advertising Sets counts: an instance can
have the mark for a set the controller no longer has, after it was
closed without being powered off.

Nothing but the power off is changed. Remove Advertising for the
instance of a BIG, and for all instances while one of them is that of
a BIG, is still sent to the controller, which refuses it, so that the
BIG keeps the train which carries its BIGInfo.

Link: https://patchwork.kernel.org/project/bluetooth/patch/20261127085525.264299-8-rolandschober1968@gmail.com/ [1]
Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 net/bluetooth/hci_sync.c | 64 ++++++++++++++++++++++++++++------------
 1 file changed, 45 insertions(+), 19 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44713..367a37aa6050 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2392,6 +2392,45 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 	return hci_start_adv_sync(hdev, instance);
 }
 
+/* Copy the instance identifiers in list order under hdev->lock.
+ * There are at most U8_MAX instances, with identifiers 1..U8_MAX.
+ * Callers can then wait for commands without retaining list pointers.
+ */
+static size_t adv_instance_list_copy(struct hci_dev *hdev, u8 *ids)
+{
+	struct adv_info *adv;
+	size_t n = 0;
+
+	hci_dev_lock(hdev);
+
+	list_for_each_entry(adv, &hdev->adv_instances, list)
+		ids[n++] = adv->instance;
+
+	hci_dev_unlock(hdev);
+
+	return n;
+}
+
+/* The controller refuses LE Clear Advertising Sets while one of the sets has
+ * periodic advertising enabled. An error does not end this: the controller
+ * may not have the set any more, and the result of LE Clear Advertising Sets,
+ * which follows, decides.
+ */
+static void hci_disable_per_advertising_all_sync(struct hci_dev *hdev)
+{
+	u8 ids[U8_MAX];
+	size_t i, n;
+
+	if (!ext_adv_capable(hdev))
+		return;
+
+	n = adv_instance_list_copy(hdev, ids);
+
+	/* Does nothing for an instance without periodic advertising */
+	for (i = 0; i < n; i++)
+		hci_disable_per_advertising_sync(hdev, ids[i]);
+}
+
 static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
 {
 	int err;
@@ -2991,25 +3030,6 @@ static int hci_pause_advertising_sync(struct hci_dev *hdev)
 	return 0;
 }
 
-/* Copy the instance identifiers in list order under hdev->lock.
- * There are at most U8_MAX instances, with identifiers 1..U8_MAX.
- * Callers can then wait for commands without retaining list pointers.
- */
-static size_t adv_instance_list_copy(struct hci_dev *hdev, u8 *ids)
-{
-	struct adv_info *adv;
-	size_t n = 0;
-
-	hci_dev_lock(hdev);
-
-	list_for_each_entry(adv, &hdev->adv_instances, list)
-		ids[n++] = adv->instance;
-
-	hci_dev_unlock(hdev);
-
-	return n;
-}
-
 /* This function enables all user advertising instances */
 static int hci_resume_advertising_sync(struct hci_dev *hdev)
 {
@@ -6774,6 +6794,7 @@ static int hci_disconnect_all_sync(struct hci_dev *hdev, u8 reason)
 
 /* This function perform power off HCI command sequence as follows:
  *
+ * Disable Periodic Advertising
  * Clear Advertising
  * Stop Discovery
  * Disconnect all connections
@@ -6796,6 +6817,11 @@ static int hci_power_off_sync(struct hci_dev *hdev)
 			goto out;
 	}
 
+	/* The periodic advertising of a BIG is still enabled here: the BIG
+	 * goes with its connections, further down.
+	 */
+	hci_disable_per_advertising_all_sync(hdev);
+
 	err = hci_clear_adv_sync(hdev, NULL, false);
 	if (err)
 		goto out;
-- 
2.47.3

