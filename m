Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041680;
	b=xnC3cbWXJQjF8CKrCjgx2OZcoPaezkKjJ+1sT0NjSOjUqoozT+W8v8rW4ZNNBgufPQSA
	 V4YH9wTirM4SEUSWFaa/7aY2/WaKgkj64pyVrMNWfvNQQ6CKa7jyyK+6wrlmz5oYi3RC1
	 C82AaD+qUUYmtV6W4D4oV/foD/X075dhlvic9fmZ2XDVLf3f6nYzGZ9z1yCKCISzfcT4d
	 SQ/0zu0jqkJP6D7MBgdg/A0RnOzlV28Ft5I7yYtZy1fsON2B+XPGcZnfgD406kuWCQ3mo
	 SKPeVdnYFkVwjksYJ7gedGdsmx1B/4QBfSBFrPDgOtHEAw+x+GnXc+8o9S9Akdu6dGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=DF1HPu38pEzPVe/duXy5KCtwHAZpbuhkdWHqP2TnXQw=;
	b=Auc8bsZHqfITxLbtQFxEGG7upmPvVJJBhEALGCRtQEqV4z8/1kTmnGlN2YxUioKaZ2uF
	 gi9Jibge27gkM5l82VsvttNVRJO3U57OxpZx/XmssknowE0wxJybyPzCh8Hj8SwrPehtg
	 MW9Z+ZOhLFR0Elm1P/yn+YxW1RLp3f/p3SvyAEBn366JhCgJWwBw0NtBBKd6Via+FY/Br
	 rmGZA3iOdU6/5iZ8VeTu4aRhvPJ6CAcHbV+aEPD9spGOpc8aTDddtbazmP4QBOTnOeHIE
	 eDA28vWWKWWMC2zkdlaiKEcgh9FlKfP0pPeI3PwR8zsBXyV9hGIyCT4Rhx2ladwF12A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=rFo3yICA;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D8B606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 12:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D8B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=rFo3yICA
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb61185057so65848675e9.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 04:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796041678; x=1796646478; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DF1HPu38pEzPVe/duXy5KCtwHAZpbuhkdWHqP2TnXQw=;
        b=rFo3yICA4zJeaO8lWLyinee9Fb8XAce5jumjCYRfW2uyJ0kth1kYDuJCT3EpGxFKj2
         wikhZuHYVcmB/vzZ9/o49yMpn+OytT996yDlgN5nGSSNSLvVQmA/8PlHSGUgsvxAmi4n
         s1vJJwzQbgnQvR3GhlgHxib7qMVDOAjhKqjh6PDnK1TFDOEmdghHd1DBMeSzob8c3w4Y
         ZByyEOUVWAxfjOu9/O32zxCTtb25pHurJ/N8MDJ6+FDMSJAWZ1avQdT6qOqAnwmspYZY
         yQhh1Y7oABB4JwzWabZnG2HvJyVx0RPUSdLtq/JowcRO41pbzLZt2RZDEfPiZDVO9i35
         mMIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041678; x=1796646478;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DF1HPu38pEzPVe/duXy5KCtwHAZpbuhkdWHqP2TnXQw=;
        b=PUzYN9Tj1VKFbc0wMOxTPsvZhjaX2zRRgxi/uYLrKrMXO5m0IlS8v3MdhXQ6vM/N/p
         Rh9Q6lvpIzlOzsN/mBlNaIaOYVwmnUoPd1ecnYQXqU+1tG256N2R6BAsS2CcOuZlySXY
         P9Qur7xjpbNDgxNiyyPSxfzhdrcGPUtrTPs904F7a8N/xCQRnOwUKWgGkeZ0LeQuaT+Q
         O6S49hONSF++LQCccrhBkX6CyjqD/hF5OoWXHq6DRQY1M8lc2GKGyM9Ri6EWEWiESFKr
         zJQHoNa68PSCWm216rkWpg90FTSATJZG8b/4QXpMTpp45AmqAlpBiGnhGAemNrJB6exX
         1Grw==
X-Gm-Message-State: APuU4Z8489A5k043evG0arGcCIV1CTExtTAYrhmZgz2sR1e+0vfKTSOR
	B5jD6lVyNoybmKTjQTqYEuj21sSBuJiDaCx5MKfMtJKintn8O/denCi3zCof50fvoyg=
X-Gm-Gg: AZFdTZfR7jddJ+kBRAJK0cVr6iRte06CclsDG2TZ+n6zIa0waYtDbLjoHxgsvXcemHD
	BmHQJX2s3yjtUkeOwBwhGv3sE/0nDsvb0FYHX8hDVsIti0HkJnSPnRUUuB24Q6+yNv2lwE/gcwP
	XWLitLC+L+wMN/4Jxv5KPpJ9broRngmsJhAEU4fEgfddfM+xwsKMUwvGYUpk3ngGJozjQx7Q2wf
	NXyoIbFJIX4kpKwx1xlsIR0heCVetPKzibtMSw2QnTVSDEjDsSINI1fSNeurhBiqkohZV2eMqXp
	Sm25bZ+xMzk7P306Chwx2N6652BuEooPhYDmGmqA+o+8J5hHI1CRtGr5Gw1EpN4R4guo9eQ9j6W
	mCe8jdBsMHjqxXzZjO8pa68E/+IXRDTXyQPiflUHBzwiS6hcofjQP8RoafA2BGh9Ml1IFszgK9o
	DCit4y8bEj05PgstF0f5hJrc5n43TY+FkbRldZcnH4t9IhPJiig9aU2yhtHwxdcLKTEtb7bvV38
	kqoHnXVEKeg0n7V5Zt3MAjX5PitTHvfcOoEzWqh3e8dPHZcdVBtb9Q4wAWHSrR+2a4mz6FIVxyV
	wux8QTL7hkfKqPmzWWeLlkmfZ8zUIWaGa6I+2RQaCFPN1LWT2+AbfHV+xj4gzf73nIy8wioRuH0
	OOsVhFkyrQQ==
X-Received: by 2002:a05:600c:3b94:b0:4bb:6f41:39be with SMTP id 5b1f17b1804b1-4bb8880ca3cmr806978635e9.15.1796041678034;
        Mon, 30 Nov 2026 04:27:58 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1142808855e9.6.2026.11.30.04.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:27:57 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 30 Nov 2026 16:27:57 +0400
Subject: [PATCH] Bluetooth: btusb: Pick the MediaTek ACL OUT endpoint by
 number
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-btusb-mt-usb30-v1-1-b23101b58349@flipper.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQ2MD3aSS0uIk3dwSXSAF5CZaGqalGBkYJxpYGCsBNRUUpaZlVoANjI6
 F8ItLk7JSk0tApijV1gIAx6Dh+XIAAAA=
X-Change-ID: 20261130-btusb-mt-usb30-a91fd203a083
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3290; i=alchark@flipper.net;
 h=from:subject:message-id; bh=uoZDuI+nGG3YKSkZY1tXfbUJ4ZnmuAAAagCnsxxUwjQ=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTzZl+IX1bk7Lk7Rze10YOv66PN/duT+6evv9NnI5mRa
 G20f7NAx0QWBjEuBksxRZa535bYTjXim7XLw+MrzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 aKRjrGPEwMUpAFPNtorhf4xlTNjmh7y2fCpb21I8t5762HP/58KvLTcrHgW//8P8cCPD/9IbIod
 m5sb8/+dqYaG+blnc/vVCxa/uCjapPGr3XB9/gQ8A
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Some MT7921 modules list two bulk OUT endpoints on their HCI interface:

T:  Bus=02 Lev=02 Prnt=02 Port=00 Cnt=01 Dev#=  4 Spd=5000 MxCh= 0
D:  Ver= 3.20 Cls=ef(misc ) Sub=02 Prot=01 MxPS= 9 #Cfgs=  1
P:  Vendor=0e8d ProdID=7961 Rev= 1.00
S:  Manufacturer=MediaTek Inc.
S:  Product=Wireless_Device
C:* #Ifs= 4 Cfg#= 1 Atr=a0 MxPwr=160mA
I:* If#= 0 Alt= 0 #EPs= 5 Cls=e0(wlcon) Sub=01 Prot=01 Driver=btusb
E:  Ad=81(I) Atr=03(Int.) MxPS=  64 Ivl=125us
E:  Ad=01(O) Atr=02(Bulk) MxPS=1024 Ivl=0ms
E:  Ad=82(I) Atr=02(Bulk) MxPS=1024 Ivl=0ms
E:  Ad=02(O) Atr=02(Bulk) MxPS=1024 Ivl=0ms
E:  Ad=8f(I) Atr=03(Int.) MxPS=   2 Ivl=125us

usb_find_common_endpoints() picks 0x01 for ACL OUT. With it the controller
scans, but connections never complete. ACL data goes through 0x02, the
endpoint that pairs with the bulk IN 0x82.

This follows the module, not the link speed. The same module lists the
same endpoints at High-Speed and fails the same way there, as it does with
every Bluetooth and Wi-Fi firmware version tried. An ALFA AWUS036AXML also
lists both at High-Speed, while a COMFAST CF-953AX at SuperSpeed has only
0x02.

Prefer the bulk OUT endpoint that shares its number with the bulk IN one,
so modules with a single bulk OUT keep their current selection.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/bluetooth/btusb_main.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 95398e2ca098..b95098a98767 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -2995,6 +2995,33 @@ static int btusb_recv_event_realtek(struct hci_dev *hdev, struct sk_buff *skb)
 	return hci_recv_frame(hdev, skb);
 }
 
+/*
+ * The ACL OUT endpoint shares its number with the bulk IN one. Some modules
+ * list an extra bulk OUT endpoint ahead of it.
+ */
+static void btusb_mtk_find_bulk_tx_ep(struct usb_interface *intf,
+				      struct btusb_data *data)
+{
+	struct usb_host_interface *alt = intf->cur_altsetting;
+	int num = usb_endpoint_num(data->bulk_rx_ep);
+	int i;
+
+	if (usb_endpoint_num(data->bulk_tx_ep) == num)
+		return;
+
+	for (i = 0; i < alt->desc.bNumEndpoints; i++) {
+		struct usb_endpoint_descriptor *ep = &alt->endpoint[i].desc;
+
+		if (usb_endpoint_is_bulk_out(ep) && usb_endpoint_num(ep) == num) {
+			dev_dbg(&intf->dev, "using bulk OUT 0x%02x instead of 0x%02x\n",
+				ep->bEndpointAddress,
+				data->bulk_tx_ep->bEndpointAddress);
+			data->bulk_tx_ep = ep;
+			return;
+		}
+	}
+}
+
 static void btusb_mtk_claim_iso_intf(struct btusb_data *data)
 {
 	struct btmtk_data *btmtk_data;
@@ -4621,6 +4648,7 @@ static int btusb_probe(struct usb_interface *intf,
 		hdev->reset = btmtk_reset_sync;
 		hdev->set_bdaddr = btmtk_set_bdaddr;
 		hdev->send = btusb_send_frame_mtk;
+		btusb_mtk_find_bulk_tx_ep(intf, data);
 		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN);
 		hci_set_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP);
 		data->recv_acl = btmtk_usb_recv_acl;

---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261130-btusb-mt-usb30-a91fd203a083

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

