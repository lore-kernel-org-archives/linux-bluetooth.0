Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948453;
	b=HVyeXcyViE/6D60WZnIcxAAmKnPdNBurRjGDeqr9SGzTDHmFI+PHzK8WIYBJG9C+k1U7
	 m67KqMpgdv6d4WPUCWztqJcg0jDRrYNL0pjrRlV9v/gVbK6XFiargMsiW6XCj1iejoMSW
	 RY0HrEBjMVR0oIx6sWapo8CrpeQhkYGTujIW/CFYqoyP5RPyZp11pbB8AoXt11Dtl4IRf
	 zkNY2AMS644g2gr3SJwtx3fEpV7fn2otJUYIGNfRAHvjH2PBtrrVHMrtLMJhIsY4uxhDc
	 NlpF2I9JlKdgulVQxyh7AhClnKrEjDg/Eo2x8zkubD+eG+fgVen/gVKpaOwU0HqEcfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QMws9cXwgSAFDokvgueFRUvBp7pa9ZGhes7z7G6Ecjw=;
	b=fSzn0gx+OamjV1l26k/mVFL6JSOCvoAEAER3L/26Afbi/Vg9Mc5qunqEU42Go1jabbNG
	 IG91qi1xQla6VJ0Dr2v4C4khOI8YZzulD1GHlbjMe2I6g8V6eUGg75evkk7otkyVrqjgT
	 7Ro543nzW1DkL/AmkJqT8f34M5iI82Szq9VcqDWDygCxhHX+dDWffjVJbGouZsXqMpKxJ
	 rUwH5AqL4UEnXygHOWapVOOWQ7orduyvTQNp9xWm6GUdJYIwhg7+mlcmOjZIHcYB6Is2p
	 L2vRGFAbS8jNcKjCYUifEy3HYPfDdmWyXYnViaokHW4Ao/YvRdl8CcUXFnmHf7kh51w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9Dh6lrR;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB7C606A33A
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 14:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB7C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9Dh6lrR
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f0a64bf454so43955f8f.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 06:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948452; x=1798553252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QMws9cXwgSAFDokvgueFRUvBp7pa9ZGhes7z7G6Ecjw=;
        b=k9Dh6lrRGS6OA7mC5NVIfOyyLVGfEHdpeVFf0n8qmoaSOErkrr0A6G2VCAMQuB6Rwp
         sUUXDFAXprZmjAok1aQPus7eGyaDGRrZTRVUGZ+bN4CM57AtN4Y5WoQ+cS5pX/z5uMO2
         uVNmvpSs+rmw2OxB6fbHiYHsFfzld1XCMKac994G337vxrbjVbWjt/xi+4UWiPeFaZW7
         Y7BjjqLuiAqd18SIR3r7VjCwrPd8zbUsoeRmlIYgMoJya5rMTFxioZctkURi7Ew4+847
         aRLEE9XNWKzCUcp7DPaIxMTG9w/k7bAOvDLgHpptjC693PD/G+PvEOPgjbHTLCmmw6XW
         uS4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948452; x=1798553252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QMws9cXwgSAFDokvgueFRUvBp7pa9ZGhes7z7G6Ecjw=;
        b=Qk7xmnrp//orIScckEudEILyruwsmoFqFoseYSHIddeLMIu9dJ5J4WRsH7OMa7kbYt
         0TbS9OZJQEZjnC6Qj0ssC7VQ3LrFvvZ3CsAUgCMoNVJNqKZiP2j7LTlfeifclykDNUzf
         /xMKagLQc2xvGOB4BC0vsu57WnZq0oubLPLwJxFjMEMtDzIRDZ5fQ+mKrXsLefZO7+A1
         SllbMEpW//aHLmfPZxxxTmJOaxBupGBo33agqCDtyPN0HCIM/Vggtqr0+p7Xq7ScWFNx
         j+ChtVkNGgiRQniSrjgUIrt6cy6esxfxqMABpTPMv1qLsrR4T/WNFSVsgw7xfQCJEVfN
         dqJw==
X-Gm-Message-State: AB4q+uFFDXoepLDF50KBC0boiiNW7UDlpmeGgGq5hEDAf+Ds6ooBu7JA
	RGVkZrerOV/L0Xi1DnsnkXFry7NFcOkbxmTrCYmMYF1f9f1azU+DY+FwXnzZUgpl
X-Gm-Gg: AZFdTZfHkf4k68UICSUfYSyEXgr07luzSXBK7nCuwvXQM4bzGaZWlQzmigWwusHlA/x
	hPbme+xAa607L591QBJIWXXbBIcKaB5ddxNrjhGIYPRUsbGeKeMfKa0AkOcgGLO6OOvmxMhCP9c
	SbmBKufdJ57lcGKugVDJrwuAGWnbdlJk75yMsHJ2MC8dj0EvKCyI5xXcvdFf141WT8dnI9B0mm+
	bThoCxjkrjsofWDrLWUjfiHGAbhaUrU6gCNT/ADnanj0OqWYPEAkSqyXJyfx7aJSs6rTtozpCd+
	UFRBl66VGHR4olIj7/Tj9A3acgV3oox7+jTzAgXaG4czv/p/5OTWMB8Ih2z4tsixt0IT2NYbCPU
	f2Mw6ZWpK8zdhcptUk1sDiUwQe96v8fiOw9FdjOnX+t5U92xyp+b1KXCNoHz0mkSeLINvEtjNGr
	cblOvlmELIho0i0B4Yt0gnVyih6a7xy24BetTTq0B8NAH5U8b1raL1KFndpo2F+wjuerTS5w5ar
	1+y9Cr1Tz3bds3Pk1hvKEXzSUbeBqWHPf1xrgXp/XnA64fAF7iJc/DITRnTR/u0sL2B6qxo6TMf
	Fw1niIrsFasKjbJk5ltLmRXOafBtdoMRvrPYA8ToaZCRr1S+56pzgUjxHceqzAYy/XGqkFTBNHw
	=
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bdcf88f4ccmr42479325e9.1.1797948451847;
        Tue, 22 Dec 2026 06:07:31 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3a5:7b00:6edb:a554:bdbe:1b26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm301629175e9.7.2026.12.22.06.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:07:31 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH 3/7] Bluetooth: Allow an advertising PA_LINK without ISO buffers
Date: Tue, 22 Dec 2026 15:07:14 +0100
Message-ID: <20261222140718.653612-4-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222140718.653612-1-rolandschober1968@gmail.com>
References: <20261222140718.653612-1-rolandschober1968@gmail.com>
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

A connection of type PA_LINK stands for periodic advertising: today for
the synchronization to a train, in the slave role, and with a later
patch for the train a PA socket advertises, in the master role.
hci_conn_add() refuses both with -ECONNREFUSED unless the controller
has ISO data buffers, as it does for CIS_LINK and BIS_LINK.

The train of an advertiser carries no ISO data, and a controller can
support periodic advertising without isochronous channels: an access
point for electronic shelf labels uses Periodic Advertising with
Responses and no ISO. On such a controller, here a Nordic SoftDevice
Controller built without ISO, no train could be started.

Keep the check for a PA_LINK in the slave role. The synchronization
belongs to an ISO socket, which may send ISO data on it, and its events
are only enabled on a controller which can broadcast ISO.

hci_tx_work() schedules ISO data for a PA_LINK as well. Without ISO
buffers there are no packets to send it with, and iso_last_tx was never
set, so every run reports a timeout while a PA_LINK exists:

  Bluetooth: hci0: link tx timeout

Leave hci_sched_iso() early on a controller without ISO buffers.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 net/bluetooth/hci_conn.c | 9 ++++++++-
 net/bluetooth/hci_core.c | 5 ++++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 1556cc3a2cf9..9116545467fd 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -1054,11 +1054,18 @@ static struct hci_conn *__hci_conn_add(struct hci_dev *hdev, int type,
 		break;
 	case CIS_LINK:
 	case BIS_LINK:
-	case PA_LINK:
 		if (!hdev->iso_mtu)
 			return ERR_PTR(-ECONNREFUSED);
 		irk = hci_get_irk(hdev, dst, dst_type);
 		break;
+	case PA_LINK:
+		/* The train of an advertiser carries no ISO data. The
+		 * synchronization to a train belongs to an ISO socket.
+		 */
+		if (!hdev->iso_mtu && role != HCI_ROLE_MASTER)
+			return ERR_PTR(-ECONNREFUSED);
+		irk = hci_get_irk(hdev, dst, dst_type);
+		break;
 	case LE_LINK:
 		if (hdev->le_mtu && hdev->le_mtu < HCI_MIN_LE_MTU)
 			return ERR_PTR(-ECONNREFUSED);
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..cbc9461cf02b 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -4027,7 +4027,10 @@ static void hci_sched_iso(struct hci_dev *hdev, __u8 type)
 
 	BT_DBG("%s", hdev->name);
 
-	if (!hci_conn_num(hdev, type))
+	/* A PA_LINK exists on a controller without ISO buffers, which has
+	 * nothing to send and nothing which could time out.
+	 */
+	if (!hdev->iso_mtu || !hci_conn_num(hdev, type))
 		return;
 
 	cnt = &hdev->iso_cnt;
-- 
2.47.3

