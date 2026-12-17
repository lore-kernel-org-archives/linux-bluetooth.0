Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541812;
	b=HJoprSADteuAIBLdrWWiJKXbq/0ymVXPO5Gf49qEW51gTLzWHKcUztvuhHYv0OR67DOy
	 deRdzTiLNIJrmcYWn/XGO3YknuiViAZ32torMraumESXPlhCe0uIpYzA0jovodtDOEp/F
	 JK1wYVfEYFc3QyIh8CMu9Z5wuewgGVlKfgjScDtIXPAlQQJXVlWgk4xxqE5pdN8XLnbah
	 C/YBxYZ3/LaxqGb218jqRHOQt4ojg9F3MfCQHpUx7eQSuiWZWpPmZH42HHX3pML7qWcIp
	 +RbHT74ZRxj7yQTB7XAbJltgSD/kX/MbDNZ8bRO4u0EXN8yjCBA723r7CEVNyGQqsQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lAXBB7yhRd7qrmAv8GWCIsBYxWKms/hgkfcQi40aPos=;
	b=Z/dTUta4z5Cs6ZiZ85q7ieuZ9Ehjv3+47q23P3QVInZ3kTTAgOLH9ILMkh1/8sDT8rIq
	 ng26q2vhYLo90mpUUYj3aSyb6SLSrvMPu5rx3Xmr0mufFZeptNwRC3AAmRFA8/LAJyxmh
	 vUS6jN16DWwewjMLkBASD+nY0170bbfGKeKw1BVbxQPV9lkiBA42pRBr07YK07eBViRGc
	 AQYCjdQ3+0TuYaMp8AT8kmT+Kav/VurEOCi3KoyCC6jHDFST4M+iB5G35wXqK3xT2a7kz
	 SSaOpcUZayzSLMTqAVGBgomIMT9bsEdq1xk0TXHD1rOuWltzVpjdErI4o56sb7dlb7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Dl/vr+b5";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E13606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 21:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E13606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dl/vr+b5
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso1226613c88.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 13:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541811; x=1798146611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lAXBB7yhRd7qrmAv8GWCIsBYxWKms/hgkfcQi40aPos=;
        b=Dl/vr+b52Wmww+4jn5sNNi4Lfw9Pf60vf2ZdQfdDLCB9QS+yLCsq/WcsLZZBj+N4YK
         DQHm1jQHafXlTyLw+pEPQJLImMIXiTxJYKUEzy378qzdP2K3eUHy6GNE2hHInQWdEOBP
         +vjlgdok5z18VoV2A+uGkGApgkc08s8vHCZwo1xEhfXwnrO2K8YOvhupvow7DvJNCvQG
         GTh1hBg/9nSFJA1M0O1abgutDw2eF6P+0jttGTeK42wz5tiu8OC6uFmCvrvh2kPRhmSa
         n8Jcb8p+VoBECVA1r5zXRJI7Mo0OjdJN3b4WUhqmeC2AtUSxpe1VegbmQNAUhIPHNP+G
         mwZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541811; x=1798146611;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lAXBB7yhRd7qrmAv8GWCIsBYxWKms/hgkfcQi40aPos=;
        b=FFtBRY51KSPNpdj0HD4xMPgWxOe7CgOnEMsJJ2/Ro4Le+YKuRKdkp225ppujF02yfl
         WCNk8TlPnxCSDM4U3W05GBVZhMdrzqQCLetD6fnr8dwaZF7elGeMTdJ278K4JqcxFOmC
         aiJHiiO2MhoIVib6gD1gDTBJpGHQsT7OiJ9EmlEqCDbCiYFlzsrFkl0NFftlp+X4lJzC
         YtZzg69ToxGuXTdMW/lJn/4yt6+ZXCXHU+JC5X0B5KL7LGCwP57iCI5kS6HzB8avWysO
         jw7ybUKEyKMJltbc7lhIbR7sTayk1tig4QyL53fQJCOmwt1JgKD2sSnt2Ps7DV5ywSb9
         M2Xg==
X-Gm-Message-State: AB4q+uGo3iNzQ8hhasRRxZm/5txRxq6Yu8jXwqrmFKFgTyIMW90JMiq1
	0jhO/maQmE6zulXHtCHRomOtewvmBXXR4a0CNGOjvshN+zGH60nmYRDbV9KkwTIB
X-Gm-Gg: AZFdTZem9P31Ml7SHwJP+h99wwP6fXBEP38ATUaG5OB2dKFceLB8sZ0pm8bxMy+pQEi
	sDhnlcfMs1upMTujnQWoKnMK0nUULlQ6amPQw0kkqMFBwkq7ivKyoqvmxvC4BSppgWbhPvGk+17
	51mpnJ9ieGL9d95VFVM5XT2MS/O6t1WLp+zsIroddVKI1ptb4gHEKCyIJPd0nusczOpngfO6C52
	SR57BIWE2bZeXY387C6kNAB/J87JbBwIv11YOaNPdkpenka+AUuYbLC1bVBU+fE5Ts6uilgcCKw
	bkBzE34SII0MOI3wIoGqSmhAyqAU04Lk2Upk+R3nyPDtmKCsjsAKC+b/wLXowMTB0NDU7NabmLv
	kcseMZp4TKchiFik2vhGG5BITBhPnmT6se5WDM567x/s9DeNSOWdfS7gHbTmq8iEKthERvXm1V8
	VSyodUO9BhIhHmo0vvZLABbwKjWDlxbiANc+Er+k6x63v0aLqLoYaKG/r+Jqj6R6YEAIWC/idSE
	nJJ0mi5kperW9Uehhs+AQezUvWa8cCCC+MJz3k0+81GtiOkygn3U2WnmEJjbkvsxs923PI+skl6
	Mw2fiTUAc/Ptmjyh4gW0czZdRZDtEBZXoToLak3Jj4VhQDgPlS62P+r6wlBi/2Q97okYC2gh8bc
	UyEP2wc4TUtvr0oZZnVx1b8/OwHLbTfZZRnwbwiY16q94rQFXFMC4fETZuNH7FsgUsHE=
X-Received: by 2002:a05:7022:b153:10b0:1b5:87bb:e4d0 with SMTP id a92af1059eb24-1bc0b86433fmr3120843c88.23.1797541811058;
        Thu, 17 Dec 2026 13:10:11 -0800 (PST)
Received: from elsa.tail30d8f3.ts.net ([2804:22a0:6629:3c00:b73a:1c88:ebf3:2484])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm20190371c88.1.2026.12.17.13.10.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:10:09 -0800 (PST)
From: =?UTF-8?q?Guilherme=20=C2=B4Elsa=C2=B4=20Coelho?= <gocoelho@gmail.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ernesto.salvetti@tambosi.tn.it,
	=?UTF-8?q?Guilherme=20=C2=B4Elsa=C2=B4=20Coelho?= <gocoelho@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: btusb: Don't use LE Coded PHY on Barrot 33fa:0010
Date: Thu, 17 Dec 2026 18:09:57 -0300
Message-ID: <20261217210957.1804194-1-gocoelho@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Barrot based USB dongle with ID 33fa:0010 (product string
"USB2.0-BT", bcdDevice 88.91) reports the LE Coded PHY feature, so the
default PHYs include it and extended scanning is set up on both LE 1M
and LE Coded. The controller never answers that command:

  < HCI Command: LE Set Extended Scan Parameters (0x08|0x0041) plen 13
          Own address type: Public (0x00)
          Filter policy: Ignore not in accept list (0x01)
          PHYs: 0x05
          Entry 0: LE 1M
            Type: Passive (0x00)
            Interval: 60.000 msec (0x0060)
            Window: 30.000 msec (0x0030)
          Entry 1: LE Coded
            Type: Passive (0x00)
            Interval: 180.000 msec (0x0120)
            Window: 90.000 msec (0x0090)

About a second after the command times out the device drops off the USB
bus and enumerates again. The adapter is powered on, scanning is
started and the controller hangs again, every 4 seconds or so, which
makes the dongle unusable as soon as bluetoothd starts background
scanning:

  Bluetooth: hci0: command 0x2041 tx timeout
  Bluetooth: hci0: Opcode 0x2041 failed: -110
  Bluetooth: hci0: start background scanning failed: -110
  usb 1-5: USB disconnect, device number 22
  usb 1-5: new full-speed USB device number 23 using xhci_hcd
  usb 1-5: New USB device found, idVendor=33fa, idProduct=0010

Set HCI_QUIRK_BROKEN_LE_CODED for this device so the LE Coded PHY is not
used. Extended scanning is then set up on LE 1M only, which the
controller accepts:

  < HCI Command: LE Set Extended Scan Parameters (0x08|0x0041) plen 8
          Own address type: Public (0x00)
          Filter policy: Ignore not in accept list (0x01)
          PHYs: 0x01
          Entry 0: LE 1M
            Type: Passive (0x00)
            Interval: 60.000 msec (0x0060)
            Window: 30.000 msec (0x0030)
  > HCI Event: Command Complete (0x0e) plen 4
        LE Set Extended Scan Parameters (0x08|0x0041) ncmd 1
          Status: Success (0x00)

The quirk is limited to 33fa:0010. 33fa:0012 shares the BTUSB_BARROT
flag but was not tested, so it is left as it is.

The hang with both PHYs and the effect of this quirk were first reported
for the same device and firmware revision in the Home Assistant
discussion linked below. The analysis of the logs, this patch and its
changelog were produced with an AI coding assistant (Claude).

Fixes: 7722d6fb54e4 ("Bluetooth: btusb: Check for unexpected bytes when defragmenting HCI frames")
Link: https://github.com/orgs/home-assistant/discussions/3759
Cc: stable@vger.kernel.org
Signed-off-by: Guilherme ´Elsa´ Coelho <gocoelho@gmail.com>
---
 drivers/bluetooth/btusb_main.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index df20d2d96..47d11db3b 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -4784,6 +4784,12 @@ static int btusb_probe(struct usb_interface *intf,
 	if (id->driver_info & BTUSB_INVALID_LE_STATES)
 		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_LE_STATES);
 
+	/* Barrot 33fa:0010 stops answering HCI commands when extended
+	 * scanning is set up on the LE Coded PHY.
+	 */
+	if ((id->driver_info & BTUSB_BARROT) && id->idProduct == 0x0010)
+		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_LE_CODED);
+
 	if (id->driver_info & BTUSB_BROKEN_HCI_TU_SIZE)
 		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE);
 

base-commit: eaf13bbb92d946ef0958202fdddc44febbfafd17
-- 
2.43.0

