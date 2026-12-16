Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457474;
	b=Qyk1exsAS2HhNk7YkNLvJrBw8eA5O72aIFlgOJnbC9e0C/d0QhSx5EABC0ofv5tJbIbK
	 mU8Ux+mz+YD8+Tf4WXx0wsgHS8NLc8HBvoBDmwvRyAhsCXQBb2Umf1Q73gYEG0yJGr/U+
	 1xHuQiJYAjfaqY6SXcVSZPwaC4ozv8O9oU8BYHk6Q1ysy5F2ZYPUmNf3nk+u8+hO4E9RN
	 FvguPFCU+2TbXQnQRR/dewdi2BO1onhk49qkqFQ8pwCLd9Fdr5IiD/zXQcVZFQLYFqXG8
	 FZJzuSRY/t6+oYZt/QJ/+i6M0dWYApZBOjSgFnnbZvwOVnBot274ST9fSkW+rbjv0rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H2uzKwJvq8UK3W8q4L1eDcGpfv4ezsIOXUJNRKDUOvk=;
	b=EqsApuwUJj7JqAyyB6i0E11XJAujqdYfqPgldhyic+xao1VdHozcjoGUGCGH1zX6KBTI
	 KTYgZthVOdUBFUFYY8VG8GA0jcgBY8wk62isnUZo2DMj1NH/duxXz2gThtcLdW0vqZjBM
	 gxXqRSa4ACkvsrYYeoPp4XIdvN+jnB0uvA9iuRtXdufqEgMf+4sXV50oP2U5pKf6D4chj
	 ThFlD0WzsikhALPUgPcnVJ1oVJCh4A7MFA0ULOFu/DRiqfnO+XQtEYjHSaADe/tooZhNY
	 WbAXOxMphj2xHlwKKBt5wZ+HyNUyG9C0bmJwP53fiMJRCmfKRppoU2UaN0lIu99hHXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/P+p637";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A5B606A33E
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 21:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A5B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/P+p637
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso75047eec.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457472; x=1798062272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H2uzKwJvq8UK3W8q4L1eDcGpfv4ezsIOXUJNRKDUOvk=;
        b=s/P+p63717KsBYBf5OVnV0TVDtsu0PtTTai63G5jSpl22YyQqiCKt57SC2S+KbVJBC
         wpXD8AQ6OovMaSi/6lvLgNKexDSaUqm3Wd+vFY5UXFCOn0eTbYG3R8w5lDL4ZnB7VFBB
         LbhnBVNXoWvGup5+QCz0Md6j2sqsFPJKViLi85oqiSGSKxOfKmV2pZpJe4aElkMWRPRU
         hjO11PInCke1yx2CjQxDJArqy9woyW0QRg3IaoZv2p0eGl004XFfd+DpcpRrEzoxhudF
         CWv/2hsy6bw5APGjMlMUVotlUYsPAC4+SVgcacdG1+o4pzoqEA9TbV4eeIjSbZPkVodX
         WXpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457472; x=1798062272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H2uzKwJvq8UK3W8q4L1eDcGpfv4ezsIOXUJNRKDUOvk=;
        b=weuojUFfe41EWuhZQdSwep7zOh+8ibA0A19clGvgQQgRvG3VuD2JoK2f5tYRavLNCe
         L3g8XYPeF/T2IpfizSpuMqq/DRdqNlXQnys5brd/ZZZ921wuddavjOfr1FH6fuMd78sA
         xbqihT+U4Lm5UT7Ddqzar52xNrhXWAo4oMfBrdNu9W4TWM2i4RQ759lJHAJzOOy+uL+I
         YnWW55ZzxPtfuHKdMe7tHxZ9jSJ31CfODOGNrJRgJ97t/H2gqQGC2OYn7a/lPqVWBIuk
         2tixnM2Qa3RgbwkL1zC97M99+hZWppxR0+ZCxoygmh3Sk4cyBKpYRh+PTr3vt8gxE/ZZ
         Bzcw==
X-Gm-Message-State: AB4q+uFHKvZhavsQfdm57eH5SC1NSLEwjjtV903y9o5W2VPJOikFQE4O
	hQSUu9WP+8Rx/12mWwUc9bUpJfnIaokIAyne6jkJ5JLq/fnYS87yOfKcNEbYFINa
X-Gm-Gg: AZFdTZdEtOlik24CsPl/DsSp24Ocz86fZZqP0/3vBD8ko1pWorV0V2IE/N76nZ8Nidv
	f7Xen1GzPLAecOkchJsVJJ/BBFMVI6/iwT7pNhcVAHSulqtcCQEaqRztH59ZWzvkscZp6/CDPmL
	fzLa7m6KkXSLqJ+7s2xmQ7ZwLzVqRSQMkqPBqHaf3S0VP/Dy7zb7z94UHtqlh1M4NT5k/eK/cZY
	ZUx0NLdPCOLkeB3qPcnuwGpfcdsPJMYUsZksVhXULHx37gjKbCVvcJNguuc5rgi3R2govCGtGa+
	LlFgE/WRMo2RLdYQSqOy+hEw7Y/g2iEYlzz7uJNglKy7c/5OVlqPRtbwYzSrhlHN6Xaw4fDaFgn
	kA4KCGn8LePsRfwpZ2hJ7IPe/L0wo+iTR08u8sJLyrl9qWMzOHA5f+4Tit+/z6XzMf1V28oF7jN
	mrc3+T8KMPQFAmdr1N6NLb8REOdpn64A8XK5CV+b9bQQrTsz7yuaEbXUb2YPGIvN/NhHNapSEpA
	Za3mTNSCjXs+cXgf+8Dy0HDbURDWhvmrjvcaEojxcvbLwWE7CzrAuo9yUccRJ1zxtrEw4vsV1YM
	X5ee+VSbvh+nfSmkyFWYGkaUlwZKQT8O9U1fcet0xl80Lg==
X-Received: by 2002:a05:7300:f691:b0:378:314:4042 with SMTP id 5a478bee46e88-38a57663874mr4782809eec.14.1797457472303;
        Wed, 16 Dec 2026 13:44:32 -0800 (PST)
Received: from Notebook35 ([201.37.177.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm14542441eec.11.2026.12.16.13.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:44:31 -0800 (PST)
From: Diego Francio <dfrancio@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	Diego Francio <dfrancio@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] Bluetooth: btusb: Disable LL Privacy on Intel JfP (8087:0aaa)
Date: Wed, 16 Dec 2026 18:44:20 -0300
Message-ID: <20261216214420.339615-3-dfrancio@gmail.com>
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
index 5655349d2..df20d2d96 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -72,6 +72,7 @@ static struct usb_driver btusb_driver;
 #define BTUSB_BARROT			BIT(28)
 #define BTUSB_BROKEN_HCI_TU_SIZE	BIT(29)
 #define BTUSB_QUALCOMM			BIT(30)
+#define BTUSB_BROKEN_LL_PRIVACY		BIT(31)
 
 static const struct usb_device_id btusb_table[] = {
 	/*
@@ -535,7 +536,8 @@ static const struct usb_device_id quirks_table[] = {
 	{ USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_BROKEN_HCI_TU_SIZE |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
-	{ USB_DEVICE(0x8087, 0x0aaa), .driver_info = BTUSB_INTEL_COMBINED },
+	{ USB_DEVICE(0x8087, 0x0aaa), .driver_info = BTUSB_INTEL_COMBINED |
+						     BTUSB_BROKEN_LL_PRIVACY },
 
 	/* Other Intel Bluetooth devices */
 	{ USB_VENDOR_AND_INTERFACE_INFO(0x8087, 0xe0, 0x01, 0x01),
@@ -4636,6 +4638,9 @@ static int btusb_probe(struct usb_interface *intf,
 			btintel_set_flag(hdev, INTEL_BROKEN_SHUTDOWN_LED);
 	}
 
+	if (id->driver_info & BTUSB_BROKEN_LL_PRIVACY)
+		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_LL_PRIVACY);
+
 	if (id->driver_info & BTUSB_MARVELL)
 		hdev->set_bdaddr = btusb_set_bdaddr_marvell;
 
-- 
2.53.0

