Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921353;
	b=OW76ppCX4/5jS3TbUodiTqfBEI+NjV8ggNcJ2mv7JpDo9RpdrykrxrKCRrGV0OtZlaB9
	 CcxAyq85JGcvxU82LE3BmizoiceFBup1CjtomzJjmba2OoqFEWkjPQ27loY94ehxPojOv
	 P/tV9k4c1VIRonVwX5WZ7Yyu5dc9U7NHHWnEJJIDIllHT01EuU8n2wGuAqwVv0cT+w+Qu
	 U1DTSYfwZdk73sDTEOtC1CAlWkfbYAk2mzMUP7eUPOUTe4h4h5igGSFTzIvFArgLINabJ
	 t0d6lHIKhasUZYrA7qwCOqhzVQLpN/8zpFKv9sQxZYde1nizw4iTvZ7boF2chN2q2sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TbO9Fp+KsZ/fE7ub9eSTNtkeN3yOYZ5JEc1LT+gJDLk=;
	b=prUvKROyOIABB1/u0kgNpOtHzIoPE+/yB9MWdBoYObRIfenHCAGSZeA0SZeW06TF/1rX
	 QojctDJEd3AmUifLgt8Axyml8JC6XpIqW07Pyvkv4hR4TzDdAqHH1FnFXGhOezQzj2Fg9
	 L6lAfsEQNIjojsYWg5XT4QeCDbN3Cn0ZOz4g4a31ykmi6xJrc0khY0+fEignK2vJnaJ6E
	 1gXSsLOZoXzVwngvFvzQoVMy9dcyUKYiYl9Cg6trkVr5xa66Z6KWiA4AhC9EoaBdGDE8j
	 52jUwhyqe5UtwwrPwwxnhZWFwG/2t0fGxvc8w2NOVjoj7o2AW9jwgsfOVQ4uQRVThbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+0AXp8S;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25FC606A682
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E25FC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+0AXp8S
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b5e346b658so25607457b3.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921351; x=1797526151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TbO9Fp+KsZ/fE7ub9eSTNtkeN3yOYZ5JEc1LT+gJDLk=;
        b=G+0AXp8SC/QBn4suJPAiB8V+zJOaQN4ThuCUkCFaP6wpCWzupu3ELEoE6vifTVkuZV
         NG8UQ7tetRhW3IcfYFHw6b3MKASUnAdpu0hBT+ykqcBqQFuQTEWnmGt2GcQJKM/KfIiK
         80vUJjTIemYA2d9bwy8rARuWM/Y7aPB5XF9I8ZZajlqMsc0NqHwn5iSSZ1pY5JUoL6s9
         JZG+RaUzOKfousDjIoeVlYpb6QSnkBrIHE9K4ywAy+vz+IYNnoSl7tbn62v/iR9tXKAj
         5hnUv1mJbmrJpHL1Dhjrwb8oX4JtCsQvY1QzHFNw2S+B9hhY0iPxhsYKmwwfsb2b1/Mf
         cbtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921351; x=1797526151;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TbO9Fp+KsZ/fE7ub9eSTNtkeN3yOYZ5JEc1LT+gJDLk=;
        b=f6mOhLaK6qfEW0gu6tyTZ3Rx3uKIMvZMobn5otRTGH4oTRyW9gdkqd3xBLE6omGfA+
         +LZIyLjz9f7Nv0JcdCLsYCk2i3NJgsQfmxK19lcCGo5lGQ9jJ656hlI8qMQeQEeKcqDB
         K7hOfLbcMXuZmq/7V9msHXYjTDk66LyY3hawLfQ22YZ2rnRLnJPWc3DolG4BUuH23f1W
         JB2WHAuZO4KIRW9cnGXw4PvGcfbv2mXnOE7XIjZR6ssqEoXeOil9sy8b3u4LGE5HHU/E
         HEXnTQA0B2lyWwShjdXZXIs67YQmBjeNQ2yIzNhyXY1EGNB7DtfG0ao6bJSF2le5NZQr
         uLSA==
X-Gm-Message-State: APuU4Z/ejzxmi8Ox3kqHK77+i9ms+kfjVWOy+03e4yD6s5YA6hCvJyLH
	1ulMRngrFCEVLot1yaADMu5s/79DaU/b9YYo1BUNWju5T/kQG8xKJs3tvxKS6uB9TgM=
X-Gm-Gg: AZFdTZfy/CUm5aLc0rQtMRbhuuiHXuCqScN3LuuzHdwYDP7fTSWKV2LOUrU8lw2hZzy
	CNvF0Repe3fYSxDgn5vOkXr0ztvS4Ev2RqA+Mhqt1u1gmV52RlPxTWbKD/lQFk3D9xumVBhwrRa
	0k0v2Om2gw7KxUQsZJim1ngTAqD9rwiw0hah/2hWuPazLt0YWxWu4JyOfZan1w58WBDkNB9zjgl
	k1p3tEqr3GXVx8avpJylUj0nMjoti5sCWatS3j/LSlQTkhCCarUHleGRE0W6iuIDqabm2tkb1Zq
	V8rnx2PXlmRIa0AlPjKIBun7KJBRZ651i9fxPoHxLILA6tHEzhAdcG/EPLzw9CXFX4P8OCubml+
	xoQVJYqjxSz1FM4XHCyOHwrRADKX0Jd39moloYJLXC8XjNT+CXQv66XMEqEKPqcTA80/Zss5QyU
	15xgeLHPVkJWg652VBlCIohfK55ezGIPyfN35q1iMACnQ4UTbTHAzC5jmL/WqIjpcdJWHW39tWa
	sPW7tg/vDG6tdGICOfefYuqUTVW94LodPRlj0FPPxQePLS3UCpM/xjVu9W+IRXpHsSTuWK5SjTU
	tuXt0T8AUEgCLi7ZfwWH3tyMiCej9p++qQjREq4=
X-Received: by 2002:a05:690e:4086:b0:67a:4c43:3bab with SMTP id 956f58d0204a3-6802db3ecb3mr3638330d50.60.1796921350625;
        Thu, 10 Dec 2026 08:49:10 -0800 (PST)
Received: from archlinux ([186.121.34.179])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802caf4b11sm3107231d50.17.2026.12.10.08.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:49:10 -0800 (PST)
From: Simon Gomez Arango <simongomezarango123@gmail.com>
To: linux-bluetooth@vger.kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Kiran K <kiran.k@intel.com>,
	Simon Gomez Arango <simongomezarango123@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: btusb: Set HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN for Intel 3168
Date: Thu, 10 Dec 2026 11:49:06 -0500
Message-ID: <20261210164906.11827-1-simongomezarango123@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The Intel Wireless-AC 3168 (8087:0aa7, Legacy ROM 2.x revision 5.0
build 25 week 20 2015) advertises HCI_Enhanced_Setup_Synchronous_Connection
in its supported commands, but rejects every invocation with "Invalid HCI
Command Parameters" (0x12). This happens for both CVSD and transparent
(mSBC) air modes, so no SCO/eSCO link can be established and HSP/HFP
headset microphones are unusable. Userspace (PipeWire) sees EINVAL on
the SCO socket:

  < HCI Command: Enhanced Setup Synch.. (0x01|0x003d) plen 59
          Handle: 256
          Transmit bandwidth: 8000
          Receive bandwidth: 8000
          Transmit Coding Format:
            Codec: CVSD (0x02)
          ...
          Input Data Path: HCI
          Output Data Path: HCI
          Input Transport Unit Size: 0
          Output Transport Unit Size: 0
          Max latency: 10
          Packet type: 0x0380
          Retransmission effort: Optimize for power consumption (0x01)
  > HCI Event: Command Status (0x0f) plen 4
        Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1
          Status: Invalid HCI Command Parameters (0x12)

The same failure occurs with the transparent coding format used for
mSBC. The transport unit sizes are already 0 here, so commit
3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for
HCI data path") does not help this controller.

The same headset works with this adapter on Windows, and with the legacy
HCI_Setup_Synchronous_Connection command on Linux. Set
HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN for this device, as is already
done for QCA and MediaTek controllers, so the core falls back to the
legacy command.

Tested on 6.18.67 with a Soundcore Life Q30 headset: with the quirk
set, both the CVSD and mSBC HFP profiles establish SCO and capture audio
from the headset microphone.

The failure was diagnosed (btmon trace above) and this patch drafted with
the help of an AI coding assistant (Claude, claude-opus-5-5). I reviewed
the change and tested the result on my hardware.

Fixes: b2af264ad3af ("Bluetooth: Add support for HCI_Enhanced_Setup_Synchronous_Connection command")
Cc: stable@vger.kernel.org
Signed-off-by: Simon Gomez Arango <simongomezarango123@gmail.com>
---

Notes:
    Testing note: the identical quirk was tested as an out-of-tree btusb build on
    6.18.67 (Arch linux-lts), where it fixes SCO for both CVSD and mSBC. This
    exact patch against bluetooth-next has not been build-tested locally; it
    only touches the Intel quirks table and probe flags in btusb_main.c.

 drivers/bluetooth/btusb_main.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index c18844e..1747ee3 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -70,6 +70,7 @@ static struct usb_driver btusb_driver;
 #define BTUSB_INTEL_NO_WBS_SUPPORT	BIT(26)
 #define BTUSB_ACTIONS_SEMI		BIT(27)
 #define BTUSB_BARROT			BIT(28)
+#define BTUSB_INTEL_BROKEN_ENH_SCO	BIT(29)
 #define BTUSB_QUALCOMM			BIT(30)
 
 static const struct usb_device_id btusb_table[] = {
@@ -530,7 +531,8 @@ static const struct usb_device_id quirks_table[] = {
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0a2b), .driver_info = BTUSB_INTEL_COMBINED },
 	{ USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
-						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
+						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED |
+						     BTUSB_INTEL_BROKEN_ENH_SCO },
 	{ USB_DEVICE(0x8087, 0x0aaa), .driver_info = BTUSB_INTEL_COMBINED },
 
 	/* Other Intel Bluetooth devices */
@@ -4628,6 +4630,10 @@ static int btusb_probe(struct usb_interface *intf,
 
 		if (id->driver_info & BTUSB_INTEL_BROKEN_SHUTDOWN_LED)
 			btintel_set_flag(hdev, INTEL_BROKEN_SHUTDOWN_LED);
+
+		if (id->driver_info & BTUSB_INTEL_BROKEN_ENH_SCO)
+			hci_set_quirk(hdev,
+				      HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN);
 	}
 
 	if (id->driver_info & BTUSB_MARVELL)
-- 
2.56.1

