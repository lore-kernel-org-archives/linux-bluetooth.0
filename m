Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417547;
	b=scTxH8VBNJ6IOhcMIjjcUUb7SC4lCwO7eRom5GtjXyEMmSDpdGulP4x+VDLvfqb7hYgN
	 Uxu7qEBq+bc63uiWcpiWnMecM6vIjM0EoR+Kcmf8PgMQhtI+tuhWlZwgnT1+Vcsw7zFA7
	 8X/L4WgN10+vfqBA0AKxSV4LUqFxaafW07xfkIt/4+6KUDnfz2HBg1VW/DrAk6cjKLtLe
	 QnkjhYjeyIobrIsyflM9I7TvaoYiLNMFetgnnYJykOL2KXh92HZ5KY/ScyYGzbiy5evHZ
	 CrkoQskfEYPiRHJYKtPVBipsG2F5muk68rsT+OFlRa6itR3uR8uVBqEN/U9W7DEA5vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SX5fGuUcqq6CU74GyjjkyEZ5cVOkFit8gTj/arneNDY=;
	b=3Qc/n5tDRLgI//7R0vRxVqpPRIsW0tShnXckbVu73C/EOzuXXW8KnegB6D5OkJS2SQDC
	 RlIgVBwD5KQGAVwDXEse43ODzSdEEgw1uEOwIV0pA2fJDDwzv4v3ymUTXel++Od9dC8Vs
	 6glAL2wEZH/3J3ul8wue3mzcYFiFKHoD4dbtlQi9mcuR3O9aSCV9mxnacU0nAAyrB3EE4
	 2sc6Lm0FwEmGl1JzltGdtGCT0S1qU6xKQOvu1qYAITlKGwrVSqPrHNMDXuyx42UjBpmpW
	 IgG99M9FybfgUnZmX+Z/L60x5bo8tJtg48H7jZsR+T3CkFpmx9Glssdi/udwcrY5ciA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BajhJvnb;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C55A606A334
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 10:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C55A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BajhJvnb
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1417132c88.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 02:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417546; x=1798022346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SX5fGuUcqq6CU74GyjjkyEZ5cVOkFit8gTj/arneNDY=;
        b=BajhJvnbfUzwqFH4Zbg9UcAUKh3DPAyUc7UThrCMXMwbySACVXXejCIgI50O9GGN9I
         Ih/73jg/pZ5AKoBd+B9OhGY8eOEovSymO0pY3GqAU602xulWb4LgWTyCSrcXRi0A4UeB
         QRyzZdk6w7igheRGdU21zi3DW+qYeVWbLuOG2Jgta4aLkcCEUTjetTzSZ3kxteo5tv8B
         dnrlHf5NltjGCfqCbAs0cC43NJbeBCzaayLHMXd55Xe92Xbj7djpgo2tB1Y2cUMx7ZbF
         9Ij85xLIiDUKJKu12b/0qUQfMjHhzEsOnjIFUitFRML7442QmWzbUnQ3QJl5rv1yf6Vl
         ux+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417546; x=1798022346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SX5fGuUcqq6CU74GyjjkyEZ5cVOkFit8gTj/arneNDY=;
        b=WWguC9q7xiBnj6yqsd/jtgxntK90E7ttvFz+cnvsf2mmdsjwSOI/cs/74zOS6y/Rx3
         P/OGSicSsvG9lUaoGqYL8R9b1F/X9x1vf5RyZwblHh8cRKzb2Rl6p1FYuc3xVdIq8eBL
         K0WGc3/xoHzgBvXJkHEkO6rH51buIwhgzITmbWeth5yudyN5POm7Ax5bbefpQFyFySbF
         qzXDb2IdQByaR4D9vjK1i9/dbgzsQ9CJIHW7OHS6UhpaS62iDVfkoN0DL3mFOCzYNEgq
         Mh0CjZXTk/U0IFiRMiN5g7gnMh0J7yYBpRdi4zFxZeZY9sRwlhT/n3KSLzlrpK6M6oMO
         EsxA==
X-Gm-Message-State: AB4q+uHiDco1VELwXZd7FebYaSfvD5Qn5DsKduPHbvu7PxX6oCDFZa4Q
	QeE+1cwrSklVMpxr9lBEWFGHCZYibYYYWTt8UNXcvWkqSn0kw206l9DfOSREsd+G
X-Gm-Gg: AZFdTZf+OZZmDYdNO9dZfNXwjkYPWuic0XUdSGRuSP7DW7YHEjsEoH/OpDJL1I+pTE0
	iuEALUWLLNP3oiLDsq/PSejWkeZJT3UDlyV6RIZvbbqU7p9eJmXAyhp1aZw/BJbJ++D8mPBmfvW
	FVJ2sGoLDP0Gva5bDiWQBfeMLObn+oiuQDvhIfGxs17LEYSw1XAvdwY7VAfDj4NC2FdvrFEoorN
	if0mu9z/PjlcptOJZJEN3/8xE9/9wZOGmPFPR9d2RcwbDOgBwIpclzMLTOow8/lgge+9OSCbaYE
	S5fF9pYy1Qb9HKelC563fVLgUGVhQfzgYd1JUgz4Jq4paJF1/hpA/AhaY5BXW/9blanA4Nfuquz
	vZlE19+LTaAAUCXnM6jhBTlet2KbKeIOFJw4TEUx6YA5aA6R2/kjW214Vbitw2AwZh1UWbRVlSr
	DDj9BkI5HowSUtAuK31xLgk1c/HMAxsKm1nQ6tOvxGcYIyLdLyqLmVg7WWrKEUZKuj/c8cvEosb
	41R7xPmJofuwu5mwGTMnNKzem1KeoTW8ddVruPmqWqOx/FQjQi0WlEtX4M88kzowzYq3E2fqFO1
	Ck27jUH52frVT7RxVHt/+aQHtyy7h5Ce3hXOCaznLtGQfjIoLXWDoZmBmMm8tOjOumdAKa/4HpY
	D4F4Wgc4xKIkaLYwSIXCZQOTWtoFQgg==
X-Received: by 2002:a05:701b:4306:10b0:1b6:f9b:bdf9 with SMTP id a92af1059eb24-1b8eec8bccfmr1645473c88.11.1797417546357;
        Wed, 16 Dec 2026 02:39:06 -0800 (PST)
Received: from Notebook35 (167-250-30-148.b3dns.com.br. [167.250.30.148])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm9645961c88.12.2026.12.16.02.39.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:39:05 -0800 (PST)
From: Diego Francio <dfrancio@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	Diego Francio <dfrancio@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] Bluetooth: btusb: Disable LL Privacy on Intel JfP (8087:0aaa)
Date: Wed, 16 Dec 2026 07:38:57 -0300
Message-ID: <20261216103857.52989-3-dfrancio@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216103857.52989-1-dfrancio@gmail.com>
References: <20261216103857.52989-1-dfrancio@gmail.com>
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

The Intel Jefferson Peak controller (Wireless-AC 9460/9462/9560,
USB 8087:0aaa) reports LL Privacy support, but since commit
e209e5ccc5ac ("Bluetooth: MGMT: Mark LL Privacy as stable") the kernel
uses it whenever the controller claims it. With BLE HID devices paired
(Logitech ERGO K860 and MX Vertical), the controller firmware then
crashes every few minutes:

  Bluetooth: hci0: Hardware error 0x0c
  Bluetooth: hci0: Exception info ...

The reset drops every connection, so keyboard and mouse stall and
reconnect over and over. Older firmware builds (2022.50 build 97 and a
2022.22 build) behave the same, so this is not a firmware version
regression.

Tested on an Intel 9462 (CNVi, Alder Lake PCH) laptop running mainline
builds: 6.1.190 and 6.12.70 are fine, while 6.17.12 and 7.0 crash every
3-15 minutes. With LL Privacy forced off in hci_sync.c on top of
Ubuntu 7.0.0-38, the same hardware and devices ran for 9 hours without
a single Hardware Error. With this patch applied on the same kernel, the
controller then ran for more than 4 hours with the keyboard and mouse
connected and no Hardware Error. The exact HCI command that crashes the
firmware was not identified.

Set HCI_QUIRK_BROKEN_LL_PRIVACY for this USB ID so the resolving list is
not used on it.

Fixes: e209e5ccc5ac ("Bluetooth: MGMT: Mark LL Privacy as stable")
Cc: stable@vger.kernel.org # 6.14+
Signed-off-by: Diego Francio <dfrancio@gmail.com>
---
 drivers/bluetooth/btusb_main.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 1390dbd09..d9e504c40 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -72,6 +72,7 @@ static struct usb_driver btusb_driver;
 #define BTUSB_BARROT			BIT(28)
 #define BTUSB_BROKEN_HCI_TU_SIZE	BIT(29)
 #define BTUSB_QUALCOMM			BIT(30)
+#define BTUSB_BROKEN_LL_PRIVACY		BIT(31)
 
 static const struct usb_device_id btusb_table[] = {
 	/*
@@ -534,7 +535,8 @@ static const struct usb_device_id quirks_table[] = {
 	{ USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_BROKEN_HCI_TU_SIZE |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
-	{ USB_DEVICE(0x8087, 0x0aaa), .driver_info = BTUSB_INTEL_COMBINED },
+	{ USB_DEVICE(0x8087, 0x0aaa), .driver_info = BTUSB_INTEL_COMBINED |
+						     BTUSB_BROKEN_LL_PRIVACY },
 
 	/* Other Intel Bluetooth devices */
 	{ USB_VENDOR_AND_INTERFACE_INFO(0x8087, 0xe0, 0x01, 0x01),
@@ -4633,6 +4635,9 @@ static int btusb_probe(struct usb_interface *intf,
 			btintel_set_flag(hdev, INTEL_BROKEN_SHUTDOWN_LED);
 	}
 
+	if (id->driver_info & BTUSB_BROKEN_LL_PRIVACY)
+		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_LL_PRIVACY);
+
 	if (id->driver_info & BTUSB_MARVELL)
 		hdev->set_bdaddr = btusb_set_bdaddr_marvell;
 
-- 
2.53.0

