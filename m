Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723348;
	b=KDHjx6wqjOngi5Ue3KxlEtW8L+hc11CM+rFC880FHjwWRPvnVHgCkV94ZabbOdKvzCx/
	 85IwjoipBUEfipgThg7IMqf4RAOOj4hvESfIjyjiZMwOgyEaFAXjbEeygQUeO1AmCnMLf
	 r5eN6iQVGbo6f5d9gQwnwlXernBFjwXcpfppNz0G16rNBWQWeEsJMYef5X9Lj9dzwFqFS
	 soe7II75M/J26pY3qo0d6i5QvxNRidOpzpZzuyxxENricufM4GCS0nAONCvrxRcNRAKD3
	 i2Ymr+RwLGyD/XXdhBaKC9w46YpMy0zLCTDC95DVLq+Qbl/O98McnSvTEvGR3ozxgmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EoiXBM48rHh0tksUegpNf9K2HJ7C2Uagkxf2HZeNI4I=;
	b=K3kIM/LJmc6CfFjlE/vzMo5SkB+pzd6oNpTkQuZCxCWsBgGKlbOzPkvqdgrBvnOgQcWY
	 CtE3x7XLUlfjFAix86HIJ29FnBjSp0aoNHiNxMDrBP8Re9LrYS4l4IKlHihaJNsJpx9Dx
	 O1IHJd6eNolksMVVG4vTFaZHqzkv1daaZ009GIT0vbL4sDWNS4q8xJLXfhruKP6ktQ9Iv
	 QwFm8KFri1bPZaMivdRsaWaJTHnZ5ndVKIVQUFeI4YqgU5/n73Qa9TP00m3Z6kgUVRsyp
	 bTMa+eudKfHyMCYXkCbnP/lOmMCjG55tU7ENNQQfRLl/BxSml35xZVEksa4UnkC4ITQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xv5P7rtu;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43818606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 13:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43818606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xv5P7rtu
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef47a892afso899354f8f.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 05:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798723347; x=1799328147; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EoiXBM48rHh0tksUegpNf9K2HJ7C2Uagkxf2HZeNI4I=;
        b=xv5P7rtuf0hjn3XnoWHL0IXqaSyy1GXZibEnZ+H5iH56E96JiOpVaLSxEEfKr7PUFB
         iPKFDWbQej5ywmeOnDDlIkH5pGXWucT4pzM1eifTwbzAt7+F//cQ/Z6Ngz2CsYY0xWd9
         QOD6JoBxaXIUC0SXQElWbd1V58PyCwHGKXVFeGySeH4d5XpW5A2GHf+E4hgVB/gkOPNR
         eB/RsGUxPOecpcySiLv/9zJq9BIW/OHaH/l+L03zTlckNrjfI9sElmnqgwnqsXLg//s1
         8D9xYgEGp38kzmayOegFDPGbmJJB4caH3/+h5S4AJ8uLNqoDiULCjSi8OJ8XshEOLKpy
         T04A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798723347; x=1799328147;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EoiXBM48rHh0tksUegpNf9K2HJ7C2Uagkxf2HZeNI4I=;
        b=DEpVDMlyW1DmZN1vetCSp8tAOrhxhF5vIleeK151ByKeDkNMfck2uxaG26vVygB/C7
         UQQASFOXKCVU5xkRdXWeSoQSPQBWS8llN76Qe5Yj7YERUApgElHNWYNcpUW1CF4ptaan
         qELnGh/KHp8FpQimBvYNOovlzPhhNaMiwr2fVZy8dvcjnoGe3PsOeak3OVyYJ/ERvg9o
         j4nDM2deequvo8Kck1pnxoXNv0GTREzMmXeh+ogOm4afl/oFgsB9WSo472g4DwMwFkVD
         rf8HX7WUsBI+HoJzdAsHzEW+T+ZvsreBldPucpMHBfNbzu7vzGGHjJdPzER0twvvh7vM
         F5gw==
X-Gm-Message-State: AB4q+uFPz4diDhWq718bsMjso3HMok9I7E2Yl832cLrwH6EVJcvlpoFj
	YSDfHPHh/8RqLDQHVIxeuBjiD6aaAUqaPvF0Wzl0Iyj5b4cbfJTc6SkByjSoAf1+
X-Gm-Gg: AZFdTZc93aPkF4Dfa/Sxeoy+KeW86Bk/2cdBQDIFyBjtZZFKS1oQFv4hFqdtLtB6NYG
	yWwI93CBrcT3dv30CDKib+RI0qwM5AxBvgnYhVqVIH7RcamR6ugrXbm30uOc4C0MUYfiSs5z2Ko
	aLSzslyh30NVTtYZs+1FWABcyZjCB3V4Q5OhhtKxcO0KhSyenfvhg1A4bd6VSXg+myiqFMT63NU
	safTCZIxq0kNln+p6Cvt/V5xkPQUdfgvGks13m1UvXyIjgHtrcrgElD9JU6RhRZSB4ok1i1UuAI
	8cv3sJKMnZDOX58utteUo+n5X4WXt5XNMhV510yTXU6a6V/SlE0SBsrxVzgKULdRsqVnCWBpPsj
	97gzg7qf9pC6513NUVag3+TzYyX65zQ9BdNYYz5csg/HvDxa/rJu87bX9FUQa4OXIt5fOFfA4Yo
	vWSyXXFcQKAOCpD3nuF3yTNGlg6U5ALDn1BAK6k137lmUPZlqdoXheJ3bssJt7BG8EK7mxtnnqu
	HpfYehcIL4dqj1PjWN7dl+dmfRtpweomvoWFh6PapgIFoo1PmujOJNjrbXDilsI8kaHEL/XQY3G
	a4Ik8koKk0ejvsHmtv3dKvb/E1OVWKkkaOH2nnqB0yR3bWMs5tcGK+FW9AWqh24BXp3m5lq46KY
	=
X-Received: by 2002:a05:600d:650f:10b0:4bf:4757:759e with SMTP id 5b1f17b1804b1-4bf475776abmr25815575e9.2.1798723346505;
        Thu, 31 Dec 2026 05:22:26 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b38e:bf00:260d:f00f:b858:8c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm679137775e9.2.2026.12.31.05.22.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 05:22:26 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [PATCH v2] Bluetooth: hci_sync: Terminate BIGs at power off
Date: Thu, 31 Dec 2026 14:22:07 +0100
Message-ID: <20261231132207.1983814-1-rolandschober1968@gmail.com>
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

The connections are looked through with hdev->lock held:
hci_le_create_big_complete() sets the flag for all the BISes of a BIG
under it.

For a BIG on instance 0x00 only the BIG is terminated: the instance has
no adv_info to say that its periodic advertising is enabled, and
terminate_big_sync() does not disable it either. Such a BIG does not
start on a controller, though: set 0x00 is set up with legacy PDUs, for
which LE Set Periodic Advertising Parameters has to be refused (7.8.61).
The nRF52840 answers Invalid HCI Command Parameters.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
v2:
 - Look through the connections with hdev->lock held.
 - Say what happens with a BIG on instance 0x00.

v1: https://lore.kernel.org/linux-bluetooth/20261231101345.1921816-1-rolandschober1968@gmail.com/

An earlier patch for this defect, "Bluetooth: hci_sync: Disable PA
before removing an advertising set" [1], disabled periodic advertising
where the advertising sets are removed, and did not terminate the BIG.
This one changes the power off only.

Tested on an nRF52840 with the SoftDevice Controller, and with the
iso-tester case of "iso-tester: Add a power off with a BIG" [2].

[1] https://lore.kernel.org/linux-bluetooth/20261127213437.121157-1-rolandschober1968@gmail.com/
[2] https://lore.kernel.org/linux-bluetooth/20261231114822.1928884-1-rolandschober1968@gmail.com/

 net/bluetooth/hci_sync.c | 52 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 1213df28abd8..cfb664fd1c61 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -6776,8 +6776,58 @@ static int hci_disconnect_all_sync(struct hci_dev *hdev, u8 reason)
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
+		/* hci_le_create_big_complete() sets the flag of all the BISes
+		 * of a BIG with hdev->lock held.
+		 */
+		hci_dev_lock(hdev);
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
+		hci_dev_unlock(hdev);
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
@@ -6800,6 +6850,8 @@ static int hci_power_off_sync(struct hci_dev *hdev)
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

