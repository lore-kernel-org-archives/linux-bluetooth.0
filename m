Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712047;
	b=5X4kaYSzhCPzewf7fqGYD+3cpJNkir9W2RqswyU7QTfUEKolte17+djlYx1n1dAupP+y
	 GaSJw1WsSk7+Fkk/BoRy5cDVgPPEll901QYuNCdujRd6xL5fP+8ewIb48qHGpUOSZ6WBC
	 Wy3ygTVicxgMTNRR5CXJCpTJK1S/HWHzIgKAHrmDfIbB/c0xMsuTr1DlQCE/9pswXYLDt
	 On9lMbNK/MrJr6ifD7B9iXbIZeZ+aN82b+bRqWT7Ea946Fu0ue5u8xcXrexeOHEBfPxaE
	 yzsDjDj+LeAq9UfuzDIE4U0tEs+Jbc+kow8LQsSutOHHwLnaDvhNGEz1ESchWfSd/LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kPHnm6cMceSG08alrUsSMamt4MHBUkHFVEYO+LwREic=;
	b=eLctBVxbfL0ZqzQ62vt7j+geoANwVNA5ay/gPfFEoQEkGW7GxKjoNDTp1DQkVdoNqxgK
	 uS6OT79UbxWOx2rSA0phb5I7iZQc4F0KYPaZCg5cuVwJGGPgu8tzHMHzS+SnQg9GUzlrV
	 VuN89ekNDnCM8nMexTBppusbSnkopokyCuWWnmxPFuGD4ndQmvh+dIfc3zb8t351b0fSW
	 yPJ5xQrONYYpPOP4sEsMf1rttTjn2qQU4SWAXfU3jZiYhQHqFcWFnr6q7SATmRg0gZnEK
	 x3KWeHubQTgWT1mMjHrB+gj504CvvCucoCrrWowpjYPCm+LWFRRDYk7phtLPSSzI7PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cr34Kpeb;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DD2606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 10:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DD2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cr34Kpeb
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8b06f6feso5023925e9.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 02:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798712045; x=1799316845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kPHnm6cMceSG08alrUsSMamt4MHBUkHFVEYO+LwREic=;
        b=cr34Kpeb4Lr4YYfj/8a73crProR/nv7peB2x0lgb5QdtAvhVsY4HKQGNaM285Z5pz6
         JMqdIoFTdopuSC5usuNvjR5U8i9hMP7i2pCGUlPUASRwCng1kFxsZcxrfjQ7wSRzlcMX
         P2ysINpX10UC737j9OlF64+F3YA1XA79oj4mAH17Pg8l60wjwOOL4thGsHyiCZyaHaW8
         AW+Mb6lckFCnO6b6jYiWMpKFnt1ANYReHAJoPU+9eJrlWoDPIGYikiwq7Nvp9QKgqMpa
         fpSMKj2htphcyiKoRrR0NhGZT0rTrUaBFkW/+sjpOvw4fl6FnFPFp64xScw6osNCOOBh
         GPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712045; x=1799316845;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kPHnm6cMceSG08alrUsSMamt4MHBUkHFVEYO+LwREic=;
        b=PpveOzPZv8vF22BsgZgMqVVIolT5dfGr5BjQcsFodsdi8wte1tpiCvoKOJS5e6fc5P
         04/M56vbV3pCEn4Vyjk0dKCaZKq4ZUnTBJHTS0xL7oXfkqFrmJz/XmXTYy8y7yu4sg6a
         k3TbkqXX8IgNTR8VmIP9/l53SbiJgAz0W3Ar0Vlh4Jc+mIHPeTGC9giQszAHIQRRrj4O
         ydVj3OsLGPWxdjNBnUJnZEcc+TEnJ3XRxdw5W/TEoHpgTZnEOUZ4JMNS8QlbkJm5n13s
         Qr1//EtBOzddAU+E6bNqdi2iT3iutHHK1KKVC3V0vKYdkYmBpdI80/JkRSTUkglTJ6Aj
         8j1A==
X-Gm-Message-State: AB4q+uFeOHbeTunVza7SxIHMDniI52SbOSBkXvzDNOBzNFNpGxpdk9pk
	FU2bAwIuXeV1j2zUd9D9rQ2vJJLLkE0q1UZf4liVS+KUonID0R9ul8b3Yekmj/HS
X-Gm-Gg: AZFdTZfSkK2hxY0aQDbANnGe2+QcTB1eibQIvpjMCti+6DD6ViTR+pSucfITfNSbug2
	5vYMnkUFFbaonXjiaDowo1J+D6osFITMwWGQHosf+GG4pNgpRv0oYXibRJT5LPScdnwYDFaxTSy
	7Bdw/P7d33s4SNmE2AFSWAKd1A3WGX0cky5Nwh0Qih9xa+ZWg4rVshLjzUZT8eFeDBF1EPHbj/i
	/o0bq5WWVVV0bi1mOf7dy5mKtbPgsZ8rV8NJLIVrUDeTyaU+2eI+cypbEd1OaOTGwXamJ1KRQD8
	fyNU8AEMFpQ34MOQVfLw+lKdgCbXjIbQik8aqgdGzDl5hb6sxflXBa3qFCCYmN6IYDQ55BWXOrl
	J7DovxARJDF0v7vD/PYE9cqsBGaywpS8upbQ3YJbcm8nKiA5puR40clRm2v/K0DaZujyJcSOWuw
	nVhZcw6i6QUvd2Kb7mCzgFiriqBkiBu9jWTHzx8M+alm6aSP7pMCHym4upzYDA0Us5zec0b/r5B
	+E3N6nfsdrR3Of1zSH1VqpVSfMp+NeyUe1ihof8o8AtCv/T38OZm6M+UUtw8rqVLEHCZhbYaZrM
	nD4aGKlbsoq7nn2f3TJh+uZg69TrDz3tBZW+S0wyfWPUpa2fTs0fuOLVDHgdyVybNKvX6HyF8eQ
	=
X-Received: by 2002:a05:600d:17:b0:4bd:d20f:7998 with SMTP id 5b1f17b1804b1-4bdd20f7ea5mr365463475e9.1.1798712045218;
        Thu, 31 Dec 2026 02:14:05 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b38e:bf00:260d:f00f:b858:8c00])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm53482224f8f.45.2026.12.31.02.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:14:04 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [PATCH] Bluetooth: hci_sync: Terminate BIGs at power off
Date: Thu, 31 Dec 2026 11:13:45 +0100
Message-ID: <20261231101345.1921816-1-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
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

With a BIG running, hci_power_off_sync() sends LE Clear Advertising Sets
while the periodic advertising of the BIG is still enabled. A controller
answers that with Command Disallowed (Core specification, Vol 4, Part E,
7.8.60), and the power off fails with it. On an nRF52840 with the
SoftDevice Controller of Nordic:

  Bluetooth: hci0: Opcode 0x203d failed: -16

  # btmgmt power off
  Set Powered for hci0 failed with status 0x0a (Busy)

What ends a BIG and its periodic advertising, terminate_big_sync(), is
queued when the last BIS of the BIG is closed. At power off that is in
hci_disconnect_all_sync(), after the sets are cleared, and the queued
work runs behind the power off.

The BlueZ emulator accepts the command in that state, so no tester
shows it: there the power off succeeds, and LE Terminate BIG is never
sent.

Terminate the BIGs and disable periodic advertising before the
advertising sets are cleared, in the order of terminate_big_sync().
HCI_CONN_BIG_CREATED is cleared for a terminated BIG, so that nothing is
left to terminate when its BIS connections are closed.

A BIG on instance 0x00 is not covered. It has no adv_info, so nothing
knows that its periodic advertising is enabled: terminate_big_sync()
does not disable it either.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
An earlier patch for this defect, "Bluetooth: hci_sync: Disable PA
before removing an advertising set" [1], disabled periodic advertising
where the advertising sets are removed, and did not terminate the BIG.
This one changes the power off only.

Tested on an nRF52840 with the SoftDevice Controller, and with a new
iso-tester case, sent separately as "iso-tester: Add a power off with a
BIG".

[1] https://lore.kernel.org/linux-bluetooth/20261127213437.121157-1-rolandschober1968@gmail.com/

 net/bluetooth/hci_sync.c | 47 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 1213df28abd8..f2b9e1f8f258 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -6776,8 +6776,53 @@ static int hci_disconnect_all_sync(struct hci_dev *hdev, u8 reason)
 	return 0;
 }
 
+/* Terminate the BIGs and disable periodic advertising before the advertising
+ * sets are cleared: LE Clear Advertising Sets is refused while periodic
+ * advertising is enabled on a set. terminate_big_sync() does it when the last
+ * BIS of a BIG is closed, but it is queued then, behind the power off.
+ */
+static void hci_terminate_bigs_sync(struct hci_dev *hdev)
+{
+	struct hci_conn *conn;
+	unsigned int instance;
+	u8 big;
+
+	while (1) {
+		big = BT_ISO_QOS_BIG_UNSET;
+
+		rcu_read_lock();
+
+		list_for_each_entry_rcu(conn, &hdev->conn_hash.list, list) {
+			if (conn->type != BIS_LINK ||
+			    conn->role != HCI_ROLE_MASTER ||
+			    !test_bit(HCI_CONN_BIG_CREATED, conn->flags))
+				continue;
+
+			if (big == BT_ISO_QOS_BIG_UNSET)
+				big = conn->iso_qos.bcast.big;
+
+			/* Leave nothing to terminate to terminate_big_sync() */
+			if (conn->iso_qos.bcast.big == big)
+				clear_bit(HCI_CONN_BIG_CREATED, conn->flags);
+		}
+
+		rcu_read_unlock();
+
+		if (big == BT_ISO_QOS_BIG_UNSET)
+			break;
+
+		hci_le_terminate_big_sync(hdev, big, HCI_ERROR_LOCAL_HOST_TERM);
+	}
+
+	/* Does nothing for an instance without periodic advertising */
+	for (instance = 1; instance <= hdev->le_num_of_adv_sets + 1; instance++)
+		hci_disable_per_advertising_sync(hdev, instance);
+}
+
 /* This function perform power off HCI command sequence as follows:
  *
+ * Terminate BIGs
+ * Disable Periodic Advertising
  * Clear Advertising
  * Stop Discovery
  * Disconnect all connections
@@ -6800,6 +6845,8 @@ static int hci_power_off_sync(struct hci_dev *hdev)
 			goto out;
 	}
 
+	hci_terminate_bigs_sync(hdev);
+
 	err = hci_clear_adv_sync(hdev, NULL, false);
 	if (err)
 		goto out;

base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.47.3

